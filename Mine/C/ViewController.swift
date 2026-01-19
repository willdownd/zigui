////
////  ViewController.swift
////  ZiGui
////
////  Created by kys-10 on 2023/4/25.
////
//
//import UIKit
//
//class ViewController: UIViewController {
//    
//    var viewBase = UIView()
//
//    override func viewDidLoad() {
//        super.viewDidLoad()
//
//        // Do any additional setup after loading the view.
//    }
//    
//    func addviewBase(){
//        viewBase.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
//        viewBase.layer.cornerRadius = 10  //设置圆角弧度
//        self.view.addSubview(viewBase)
//        viewBase.snp.makeConstraints { (make) -> Void in
//            make.height.equalTo(120)
//            make.left.equalTo(view).offset(20)
//            make.right.equalTo(view).offset(-20)
//            make.top.equalTo(view1.snp_bottom).offset(20)
//               }
//    }
//    
//}
