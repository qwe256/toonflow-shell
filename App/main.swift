import UIKit
import WebKit
class VC: UIViewController {
 var wv: WKWebView!
 override func viewDidLoad(){ super.viewDidLoad(); let c=WKWebViewConfiguration(); c.websiteDataStore = .nonPersistent(); wv=WKWebView(frame:.zero,configuration:c); view.addSubview(wv); wv.frame=view.bounds; wv.autoresizingMask=[.flexibleWidth,.flexibleHeight]
  let b=UIButton(type:.system); b.setTitle("设置",for:.normal); b.frame=CGRect(x:view.bounds.width-70,y:50,width:60,height:36); b.autoresizingMask=[.flexibleLeftMargin]; b.backgroundColor=UIColor.black.withAlphaComponent(0.5); b.setTitleColor(.white,for:.normal); b.layer.cornerRadius=8; b.addTarget(self,action:#selector(setURL),for:.touchUpInside); view.addSubview(b)
  load() }
 func load(){ let url=UserDefaults.standard.string(forKey:"server") ?? ""
  if let u=URL(string:url), !url.isEmpty { wv.load(URLRequest(url:u)) } else {
   wv.loadHTMLString("<meta name=viewport content='width=device-width'><body style='font-family:sans-serif;padding:40px'><h2>影 · 漫剧工作台</h2><p>点右上角设置，填后台地址</p></body>",baseURL:nil) } }
 @objc func setURL(){ let a=UIAlertController(title:"后台地址",message:nil,preferredStyle:.alert)
  a.addTextField{ $0.text=UserDefaults.standard.string(forKey:"server"); $0.placeholder="https://..." }
  a.addAction(UIAlertAction(title:"保存",style:.default){ _ in UserDefaults.standard.set(a.textFields?.first?.text ?? "",forKey:"server"); self.load() })
  a.addAction(UIAlertAction(title:"取消",style:.cancel)); present(a,animated:true) }
}
class AD: UIResponder, UIApplicationDelegate { var window:UIWindow?
 func application(_ a:UIApplication,didFinishLaunchingWithOptions o:[UIApplication.LaunchOptionsKey:Any]?)->Bool{ window=UIWindow(frame:UIScreen.main.bounds); window?.rootViewController=VC(); window?.makeKeyAndVisible(); return true } }
UIApplicationMain(CommandLine.argc, CommandLine.unsafeArgv, nil, NSStringFromClass(AD.self))
