import UIKit
import WebKit
class VC: UIViewController, WKNavigationDelegate {
 let wv = WKWebView()
 override func viewDidLoad(){ super.viewDidLoad(); view.addSubview(wv); wv.frame=view.bounds; wv.autoresizingMask=[.flexibleWidth,.flexibleHeight]
  let url = UserDefaults.standard.string(forKey:"server") ?? ""
  if let u=URL(string:url), !url.isEmpty { wv.load(URLRequest(url:u)) } else {
   wv.loadHTMLString("<meta name=viewport content='width=device-width'><body style='font-family:sans-serif;padding:40px'><h2>影 · 漫剧工作台</h2><p>后台入口待配置</p></body>", baseURL:nil) } }
}
class AD: UIResponder, UIApplicationDelegate { var window:UIWindow?
 func application(_ a:UIApplication,didFinishLaunchingWithOptions o:[UIApplication.LaunchOptionsKey:Any]?)->Bool{ window=UIWindow(frame:UIScreen.main.bounds); window?.rootViewController=VC(); window?.makeKeyAndVisible(); return true } }
UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AD.self))
