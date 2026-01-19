//
//  RootNavigationController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit

class RootNavigationController: UINavigationController{
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.defaultSetting()
    }
    
    func defaultSetting(){
        
        //导航栏的背景色与标题设置
        self.navigationBar.barStyle = UIBarStyle.default
        self.navigationBar.barTintColor = UIColor.white
//        self.navigationBar.isTranslucent = false
        self.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor : UIColor.colorWithRGB(r:51/255, g: 51/255, b: 51/255, alpha: 1),NSAttributedString.Key.font:UIFont.systemFont(ofSize:17)]
        UIApplication.shared.statusBarStyle = UIStatusBarStyle.default
    }
    
    override func pushViewController(_ viewController: UIViewController, animated: Bool) {
        
        if self.children.count > 0{
            viewController.tabBarController?.tabBar.isHidden=true
            
            //导航栏返回按钮自定义
            let backButton = UIButton(frame:CGRect.init(x:15, y: 2, width: 30, height: 40))
            backButton.imageEdgeInsets = UIEdgeInsets(top: 0,left: 10,bottom: 0,right: 10)
            backButton.setImage(UIImage.init(named:"Icon_add"), for: UIControl.State.normal)
            backButton.addTarget(self, action:#selector(self.didBackButton(sender:)), for: UIControl.Event.touchUpInside)
            backButton.sizeToFit()
            viewController.navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView:backButton)
        }
        super.pushViewController(viewController, animated: true)
    }
    
    //点击事件
    @objc func didBackButton(sender:UIButton){
        self.popViewController(animated:true)
    }
}
