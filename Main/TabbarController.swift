//
//  TabbarController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit

class TabbarController: UITabBarController , RootTabBarDelegate{
    
    let tabBarNormalImages = ["btn_home_normal","btn_find_normal","btn_store_normal","btn_user_normal"]
    let tabBarSelectedImages = ["btn_home_selected","btn_find_selected","btn_store_selected","btn_user_selected"]
    let tabBarTitles = ["首页","发现","商城","我的"]
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        
        UITableView.appearance().tableFooterView = UIView()
        UITableView.appearance().backgroundColor = UIColor.colorWithHexString("f3f3f5")
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let tab = RootTabBar()
        tab.addDelegate = self
        self.setValue(tab, forKey: "tabBar")
        self.setRootTabbarConntroller()
        // Do any additional setup after loading the view.
    }
    
    /// 上传按钮执行方法
    func addClick() {
        
        print("add succeed")
        
        
    }
    
    func setRootTabbarConntroller(){
        
        var vc : UIViewController?
        
        for i in 0..<self.tabBarNormalImages.count {
            
            //创建根控制器
            switch i {
            case 0:
                vc = HomeController()
            case 1:
                vc = SecondeController()
            case 2:
                vc = StoreController()
            case 3:
                vc = MineController()
            default:
                break
            }

//            vc!.view.backgroundColor = .white
            //创建导航控制器
            let nav = RootNavigationController.init(rootViewController: vc!)
            
            //1.创建tabbarItem
            /*这些设置都可以使用默认的，但不排除有些设计人员喜欢将tabbar的文字调大，所以这里写上更改方式*/
            let barItem = UITabBarItem.init(title: self.tabBarTitles[i], image: UIImage.init(named: self.tabBarNormalImages[i])?.withRenderingMode(.alwaysOriginal), selectedImage: UIImage.init(named: self.tabBarSelectedImages[i])?.withRenderingMode(.alwaysOriginal))
//            barItem.titlePositionAdjustment = UIOffset.init(horizontal: 0, vertical: 0)
            //2.更改字体颜色x
            barItem.setTitleTextAttributes([NSAttributedString.Key.foregroundColor : UIColor.colorWithHexString("cccccc")], for: .normal)
            barItem.setTitleTextAttributes([NSAttributedString.Key.foregroundColor : UIColor.colorWithHexString("21d1c1")], for: .selected)
            // MARK: 这里更改tabbarItem的图片文字相关，比如大小/位置等
            barItem.setTitleTextAttributes([NSAttributedString.Key.font : UIFont.systemFont(ofSize: 17)], for: .normal)
            barItem.setTitleTextAttributes([NSAttributedString.Key.font : UIFont.systemFont(ofSize: 17)], for: .selected)
            barItem.imageInsets = UIEdgeInsets(top: -10,left: 0,bottom: -10,right: 0)
            
            //设置标题
            if i == 0 || i == 2 || i == 3{
            vc?.title = self.tabBarTitles[i]
            }
            //设置根控制器
            vc?.tabBarItem = barItem
            
            //添加到当前控制器
            self.addChild(nav)
        }
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
   
}
