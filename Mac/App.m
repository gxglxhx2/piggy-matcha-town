#import <Cocoa/Cocoa.h>
#import <WebKit/WebKit.h>
#import <Security/Security.h>
@interface Town : NSObject <NSApplicationDelegate, WKUIDelegate,WKScriptMessageHandler,WKNavigationDelegate>
@property NSWindow *win;
@property WKWebView *web;
@end
@implementation Town
- (void)applicationDidFinishLaunching:(NSNotification*)note {
 NSMenu *menu=[NSMenu new],*items=[NSMenu new]; NSMenuItem *main=[menu addItemWithTitle:@"" action:nil keyEquivalent:@""];
 [items addItemWithTitle:@"全屏显示" action:@selector(toggleFullScreen:) keyEquivalent:@"f"];
 [items addItemWithTitle:@"最小化" action:@selector(performMiniaturize:) keyEquivalent:@"m"];
 [items addItemWithTitle:@"退出抹茶小镇" action:@selector(terminate:) keyEquivalent:@"q"];main.submenu=items;NSApp.mainMenu=menu;
 NSRect screen=NSScreen.mainScreen.visibleFrame;
 self.win=[[NSWindow alloc] initWithContentRect:NSMakeRect(0,0,MIN(1440,screen.size.width*.95),MIN(940,screen.size.height*.93)) styleMask:NSWindowStyleMaskTitled|NSWindowStyleMaskClosable|NSWindowStyleMaskResizable|NSWindowStyleMaskMiniaturizable backing:NSBackingStoreBuffered defer:NO];
 self.win.releasedWhenClosed=NO;self.win.title=@"德胜门小猪 · 抹茶小镇";self.win.minSize=NSMakeSize(780,540);[self.win setFrameAutosaveName:@"MatchaWindow"];
 WKWebViewConfiguration *cfg=[WKWebViewConfiguration new];cfg.mediaTypesRequiringUserActionForPlayback=WKAudiovisualMediaTypeNone;[cfg.userContentController addScriptMessageHandler:self name:@"town"];
 NSString *resume=[NSUserDefaults.standardUserDefaults stringForKey:@"savedTown"];
 if(resume){
 NSData *json=[NSJSONSerialization dataWithJSONObject:@[resume] options:0 error:NULL];
 NSString *source=[NSString stringWithFormat:@"try{localStorage.setItem('matcha-town-3d',(%@)[0])}catch(e){}",[[NSString alloc] initWithData:json encoding:NSUTF8StringEncoding]];
 [cfg.userContentController addUserScript:[[WKUserScript alloc] initWithSource:source injectionTime:WKUserScriptInjectionTimeAtDocumentStart forMainFrameOnly:YES]];}
 NSString *bridge=@"window.addEventListener('pagehide',()=>{try{save()}catch(e){}});window.addEventListener('load',()=>{let t=setInterval(()=>{if(typeof ready!=='undefined'&&ready){clearInterval(t);window.webkit.messageHandlers.town.postMessage('ready')}},200)});";
 [cfg.userContentController addUserScript:[[WKUserScript alloc] initWithSource:bridge injectionTime:WKUserScriptInjectionTimeAtDocumentStart forMainFrameOnly:YES]];
 self.web=[[WKWebView alloc]initWithFrame:self.win.contentView.bounds configuration:cfg];self.web.UIDelegate=self;self.web.navigationDelegate=self;
 self.win.contentView=self.web; [self.win center];[self.win makeKeyAndOrderFront:nil];[NSApp activateIgnoringOtherApps:YES];
 NSURL *file=[NSBundle.mainBundle URLForResource:@"index" withExtension:@"html"];
 [self.web loadFileURL:file allowingReadAccessToURL:file.URLByDeletingLastPathComponent];
}
-(NSDictionary*)mailKeyQuery{return @{(__bridge id)kSecClass:(__bridge id)kSecClassGenericPassword,(__bridge id)kSecAttrService:@"local.deshengmen.matchatown3d.mail",(__bridge id)kSecAttrAccount:@"resend"};}
-(NSString*)mailKey{NSMutableDictionary *q=[[self mailKeyQuery] mutableCopy];q[(__bridge id)kSecReturnData]=@YES;CFTypeRef result=NULL;OSStatus status=SecItemCopyMatching((__bridge CFDictionaryRef)q,&result);if(status!=errSecSuccess)return nil;return [[NSString alloc]initWithData:CFBridgingRelease(result) encoding:NSUTF8StringEncoding];}
-(void)mailReply:(NSString*)message success:(BOOL)success{dispatch_async(dispatch_get_main_queue(),^{NSData *d=[NSJSONSerialization dataWithJSONObject:@[message,@(success)] options:0 error:NULL];NSString *j=[[NSString alloc]initWithData:d encoding:NSUTF8StringEncoding];[self.web evaluateJavaScript:[NSString stringWithFormat:@"mailResult.apply(null,%@)",j] completionHandler:nil];});}
-(void)configureMail{
 NSAlert *a=[NSAlert new];a.messageText=@"贺卡邮件配置 · Email setup";a.informativeText=@"填写 Resend API Key 和已验证的发件地址。密钥仅保存在这台 Mac 的钥匙串中，不会写入源码或存档。留空密钥则保留已有配置。\nEnter a Resend API key and a verified sender. The key stays in macOS Keychain.";
 [a addButtonWithTitle:@"保存 Save"];[a addButtonWithTitle:@"取消 Cancel"];[a addButtonWithTitle:@"清除配置 Remove"];
 NSView *v=[[NSView alloc]initWithFrame:NSMakeRect(0,0,390,115)];
 NSTextField *sender=[[NSTextField alloc]initWithFrame:NSMakeRect(0,66,390,25)];sender.placeholderString=@"发件邮箱 Sender address";sender.stringValue=[NSUserDefaults.standardUserDefaults stringForKey:@"cardMailFrom"]?:@"";
 NSSecureTextField *key=[[NSSecureTextField alloc]initWithFrame:NSMakeRect(0,20,390,25)];key.placeholderString=@"Resend API key · re_…";[v addSubview:sender];[v addSubview:key];a.accessoryView=v;
 [a beginSheetModalForWindow:self.win completionHandler:^(NSModalResponse result){
 if(result==NSAlertThirdButtonReturn){SecItemDelete((__bridge CFDictionaryRef)[self mailKeyQuery]);[NSUserDefaults.standardUserDefaults removeObjectForKey:@"cardMailFrom"];[self mailReply:@"邮件配置已清除。Email configuration removed." success:YES];return;}
 if(result!=NSAlertFirstButtonReturn)return;
 NSString *from=[sender.stringValue stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];NSString *secret=[key.stringValue stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
 if(![from containsString:@"@"]||[from containsString:@"\n"]){[self mailReply:@"请输入有效的发件邮箱。Enter a valid sender address." success:NO];return;}
 if(secret.length){if(![secret hasPrefix:@"re_"]){[self mailReply:@"API Key 应以 re_ 开头。The API key must begin with re_." success:NO];return;}NSDictionary *query=[self mailKeyQuery];NSDictionary *value=@{(__bridge id)kSecValueData:[secret dataUsingEncoding:NSUTF8StringEncoding]};OSStatus status=SecItemUpdate((__bridge CFDictionaryRef)query,(__bridge CFDictionaryRef)value);if(status==errSecItemNotFound){NSMutableDictionary *q=[query mutableCopy];[q addEntriesFromDictionary:value];status=SecItemAdd((__bridge CFDictionaryRef)q,NULL);}if(status!=errSecSuccess){[self mailReply:@"无法保存到钥匙串，请重试。Could not save the key." success:NO];return;}}
 if(![self mailKey].length){[self mailReply:@"请填入邮件服务 API Key。Enter an API key to finish setup." success:NO];return;}
 [NSUserDefaults.standardUserDefaults setObject:from forKey:@"cardMailFrom"];[self mailReply:@"配置已保存，可以发送贺卡。Email setup saved." success:YES];}];
}
-(void)handleCard:(NSDictionary*)body{
 NSString *op=body[@"op"];if([op isEqualToString:@"mailSettings"]){[self configureMail];return;}
 if(![@[@"exportCard",@"printCard",@"sendCard"] containsObject:op])return;
 NSString *encoded=body[@"data"];if(![encoded isKindOfClass:NSString.class]||encoded.length>12000000)return;
 NSData *data=[[NSData alloc]initWithBase64EncodedString:encoded options:0];NSImage *image=[[NSImage alloc]initWithData:data];if(!image){[self mailReply:@"贺卡图片无法读取。Could not read card image." success:NO];return;}
 NSImageView *view=[[NSImageView alloc]initWithFrame:NSMakeRect(0,0,900,600)];view.image=image;view.imageScaling=NSImageScaleAxesIndependently;
 if([op isEqualToString:@"printCard"]){NSPrintInfo *info=[NSPrintInfo.sharedPrintInfo copy];info.orientation=NSPaperOrientationLandscape;info.horizontalPagination=NSPrintingPaginationModeFit;info.verticalPagination=NSPrintingPaginationModeFit;info.horizontallyCentered=YES;info.verticallyCentered=YES;NSPrintOperation *print=[NSPrintOperation printOperationWithView:view printInfo:info];[print runOperationModalForWindow:self.win delegate:nil didRunSelector:NULL contextInfo:NULL];return;}
 if([op isEqualToString:@"exportCard"]){BOOL pdf=[body[@"format"] isEqualToString:@"pdf"];NSData *output=pdf?[view dataWithPDFInsideRect:view.bounds]:data;if([NSProcessInfo.processInfo.arguments containsObject:@"--probe"]){NSString *path=[NSFileManager.defaultManager.currentDirectoryPath stringByAppendingPathComponent:pdf?@"work/native-card.pdf":@"work/native-card.png"];[output writeToFile:path atomically:YES];NSLog(@"Card export %@: %lu bytes",pdf?@"PDF":@"PNG",(unsigned long)output.length);return;}NSSavePanel *panel=NSSavePanel.savePanel;panel.nameFieldStringValue=[NSString stringWithFormat:@"%@.%@",body[@"filename"]?:@"PiggyGreeting",pdf?@"pdf":@"png"];[panel beginSheetModalForWindow:self.win completionHandler:^(NSModalResponse r){if(r==NSModalResponseOK){NSError *e=nil;[output writeToURL:panel.URL options:NSDataWritingAtomic error:&e];if(e)[[NSAlert alertWithError:e]runModal];}}];return;}
 NSString *to=body[@"to"],*key=[self mailKey],*from=[NSUserDefaults.standardUserDefaults stringForKey:@"cardMailFrom"];
 if(!key.length||!from.length){[self mailReply:@"请先填写邮件配置，再发送贺卡。Set up your email service first." success:NO];return;}
 if(![to isKindOfClass:NSString.class]||![to containsString:@"@"]||[to containsString:@"\n"]||to.length>254){[self mailReply:@"收件邮箱不正确。Invalid recipient address." success:NO];return;}
 NSString *subject=body[@"title"]?:@"A greeting from Piggy Matcha Town";
 NSDictionary *payload=@{@"from":from,@"to":@[to],@"subject":subject,@"text":[NSString stringWithFormat:@"%@\n\nFrom %@ · Piggy's Matcha Town\n贺卡见附件 / Your greeting card is attached.",body[@"text"]?:@"",body[@"sender"]?:@"a friend"],@"attachments":@[@{@"filename":@"PiggyMatchaTown-Greeting.png",@"content":encoded}]};
 NSMutableURLRequest *req=[NSMutableURLRequest requestWithURL:[NSURL URLWithString:@"https://api.resend.com/emails"]];req.HTTPMethod=@"POST";req.timeoutInterval=35;[req setValue:[@"Bearer " stringByAppendingString:key] forHTTPHeaderField:@"Authorization"];[req setValue:@"application/json" forHTTPHeaderField:@"Content-Type"];[req setValue:body[@"request"]?:NSUUID.UUID.UUIDString forHTTPHeaderField:@"Idempotency-Key"];req.HTTPBody=[NSJSONSerialization dataWithJSONObject:payload options:0 error:NULL];
 [[[NSURLSession sharedSession]dataTaskWithRequest:req completionHandler:^(NSData *d,NSURLResponse *r,NSError *e){NSInteger status=[(NSHTTPURLResponse*)r statusCode];if(e){[self mailReply:@"网络请求失败，请检查网络后重试。Network error; check your connection." success:NO];return;}NSDictionary *json=d?[NSJSONSerialization JSONObjectWithData:d options:0 error:NULL]:nil;if(status>=200&&status<300&&[json isKindOfClass:NSDictionary.class]&&json[@"id"]){[self mailReply:@"贺卡已提交发送，请留意收件箱或垃圾邮件。Card accepted for sending; check the inbox or spam folder." success:YES];}else{NSString *message=status==401||status==403?@"发送失败，请检查 API Key 和已验证的发件域名。Check the API key and verified sender domain.":@"邮件服务未接受发送，请稍后重试或检查配置。Email service rejected the request; check setup or try again later.";[self mailReply:message success:NO];}}]resume];
}

-(void)userContentController:(WKUserContentController *)c didReceiveScriptMessage:(WKScriptMessage*)m{
 if(!m.frameInfo.mainFrame||!m.frameInfo.request.URL.isFileURL)return;
 if([m.body isKindOfClass:NSDictionary.class]){[self handleCard:m.body];return;}
 if(![m.body isKindOfClass:NSString.class])return;
 if([m.body hasPrefix:@"store:"]){if(![NSProcessInfo.processInfo.arguments containsObject:@"--probe"])[NSUserDefaults.standardUserDefaults setObject:[m.body substringFromIndex:6] forKey:@"savedTown"];return;}
 if([m.body isEqualToString:@"print"]){NSPrintInfo *info=[NSPrintInfo.sharedPrintInfo copy];info.horizontalPagination=NSPrintingPaginationModeFit;info.verticalPagination=NSPrintingPaginationModeAutomatic;NSPrintOperation *op=[self.web printOperationWithPrintInfo:info];op.showsPrintPanel=YES;[op runOperationModalForWindow:self.win delegate:nil didRunSelector:NULL contextInfo:NULL];return;}
 if([m.body isEqualToString:@"full"]){[self.win toggleFullScreen:nil];return;}
 if([m.body isEqualToString:@"ready"]){NSLog(@"Town ready");
 if([NSProcessInfo.processInfo.arguments containsObject:@"--probe"]){
 if([NSProcessInfo.processInfo.arguments containsObject:@"--probe-card"]){[self.web evaluateJavaScript:@"openCard();cardField('theme',14);cardAdd(5);exportCard('png');exportCard('pdf')" completionHandler:^(id r,NSError *e){if(e)NSLog(@"Card probe: %@",e);}];}
 dispatch_after(dispatch_time(DISPATCH_TIME_NOW,2*NSEC_PER_SEC),dispatch_get_main_queue(),^{
 [self.web takeSnapshotWithConfiguration:nil completionHandler:^(NSImage *img,NSError *err){
 if(img){NSBitmapImageRep *rep=[NSBitmapImageRep imageRepWithData:img.TIFFRepresentation];[[rep representationUsingType:NSBitmapImageFileTypeJPEG properties:@{}] writeToFile:[NSFileManager.defaultManager.currentDirectoryPath stringByAppendingPathComponent:@"work/native.jpg"] atomically:YES];}
 [NSApp terminate:nil];}];});}return;}
 NSSavePanel *p=NSSavePanel.savePanel;p.nameFieldStringValue=@"抹茶小镇存档.json";
 [p beginSheetModalForWindow:self.win completionHandler:^(NSModalResponse result){if(result==NSModalResponseOK){NSError *e=nil;[m.body writeToURL:p.URL atomically:YES encoding:NSUTF8StringEncoding error:&e];if(e)[[NSAlert alertWithError:e] runModal];}}];
}
-(void)webView:(WKWebView*)web runOpenPanelWithParameters:(WKOpenPanelParameters*)params initiatedByFrame:(WKFrameInfo*)frame completionHandler:(void (^)(NSArray<NSURL*>*))cb{
 NSOpenPanel *p=NSOpenPanel.openPanel;[p beginSheetModalForWindow:self.win completionHandler:^(NSModalResponse r){cb(r==NSModalResponseOK?p.URLs:nil);}];
}
-(NSApplicationTerminateReply)applicationShouldTerminate:(NSApplication*)app{
 [self.web evaluateJavaScript:@"if(typeof save==='function')save()" completionHandler:^(id r,NSError *e){[NSApp replyToApplicationShouldTerminate:YES];}];return NSTerminateLater;
}
-(BOOL)applicationShouldTerminateAfterLastWindowClosed:(NSApplication*)app{return YES;}
@end
int main(){@autoreleasepool{[NSApplication sharedApplication];[NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];Town *d=[Town new];NSApp.delegate=d;[NSApp run];}return 0;}
