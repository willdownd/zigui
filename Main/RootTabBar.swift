//
//  RootTabBar.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit

/// 上传按钮点击代理
protocol RootTabBarDelegate:NSObjectProtocol {
    func addClick()
}

/// 自定义tabbar，修改UITabBarButton的位置
class RootTabBar: UITabBar {
    
    weak var addDelegate: RootTabBarDelegate?
    private lazy var callButton:UIButton = {
        return UIButton()
    }()

    override init(frame: CGRect) {
        
        super.init(frame: frame)
        callButton.setBackgroundImage(UIImage.init(named: "Icon_call1"), for: .normal)
        callButton.addTarget(self, action: #selector(RootTabBar.callButtonClick), for: .touchUpInside)
        self.addSubview(callButton)
        /// tabbar设置背景色
        //        self.shadowImage = UIImage()
        self.backgroundImage = UIColor.creatImageWithColor(color: UIColor.white)
        self.backgroundColor = .white
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    @objc func callButtonClick(){
        if addDelegate != nil{
            addDelegate?.addClick()
        }
    }

    override func layoutSubviews() {
        
        super.layoutSubviews()
        
        let buttonX = self.frame.size.width/5
        var index = 0
        for barButton in self.subviews{
            
            if barButton.isKind(of: NSClassFromString("UITabBarButton")!){
                
                if index == 2{
                    /// 设置添加按钮位置
                    callButton.frame.size = CGSize.init(width: (callButton.currentBackgroundImage?.size.width)!, height: (callButton.currentBackgroundImage?.size.height)!)
                    callButton.center = CGPoint.init(x: self.center.x, y: self.frame.size.height/2 - 18)
                    index += 1
                }
                barButton.frame = CGRect.init(x: buttonX * CGFloat(index), y: 0, width: buttonX, height: self.frame.size.height)
                index += 1
                
            }
        }
        self.bringSubviewToFront(callButton)
    }
    
    /// 重写hitTest方法，监听按钮的点击 让凸出tabbar的部分响应点击
    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        
        /// 判断是否为根控制器
        if self.isHidden {
            /// tabbar隐藏 不在主页 系统处理
            return super.hitTest(point, with: event)
            
        }else{
            /// 将单钱触摸点转换到按钮上生成新的点
            let onButton = self.convert(point, to: self.callButton)
            /// 判断新的点是否在按钮上
            if self.callButton.point(inside: onButton, with: event){
                return callButton
            }else{
                /// 不在按钮上 系统处理
                return super.hitTest(point, with: event)
            }
        }
    }
}
