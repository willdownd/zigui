//
//  MineController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit
import SnapKit

class MineController: UIViewController,UITableViewDelegate, UITableViewDataSource {
    
    let K = 8
   var tableView = UITableView()
    
   //分组头标题
   var articleHeaders:[String]!
   //所有文章标题
   var articleNames:Dictionary<Int, [String]>!
   let width = UIScreen.main.bounds.width
   let height = UIScreen.main.bounds.height
    
    var aheaderView = UIView()
    
    var viewBase = UIView()
    var stackView: UIStackView!
    let images = ["wodedingdan1","yinhangka1","wodeyuyue","shenfenrenzheng2"]
    let titles = ["我的订单","银行卡","我的预约","身份认证"]
    
   override func loadView() {
       super.loadView()
   }
    
    
   override func viewDidLoad() {
       super.viewDidLoad()
     
       self.InitDate()

       let baseimage = UIImageView()
       baseimage.frame = view.bounds
       baseimage.image = UIImage(named: "yellow")
       tableView.backgroundView = baseimage
       //创建表视图
       tableView.frame = view.bounds
       tableView.delegate = self
       tableView.dataSource = self
       tableView.tableHeaderView = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 220))
     
//       self.view.addSubview(backGround1)
   
       let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: width, height: 220))
//       imageView.image = UIImage(named: "yellow")
       aheaderView.addSubview(imageView)
       
       let button1:UIButton = UIButton(type: .system)
        button1.frame = CGRect(x: 20, y: 20, width: 70, height:70)
        button1.setBackgroundImage(UIImage(named: "dinglaotou"), for: .normal)
       
        //设置遮罩
        button1.layer.masksToBounds = true
        //设置圆角半径(宽度的一半)，显示成圆形。
        button1.layer.cornerRadius = width/2
        button1.layer.cornerRadius = 25
       // button1.addTarget(self, action: Selector, for: .touchUpInside)
        aheaderView.addSubview(button1)
       
       let User1 = User(name: "哈喽田师傅", icon:"beijing", id: "ID:15387473535")
       let userName = UILabel(frame: CGRect(x: 98, y: 20, width: 180, height: 30))
       userName.text = User1.name
       userName.textColor = .black
       userName.font = UIFont.systemFont(ofSize: 20)
       aheaderView.addSubview(userName)
       
       let userId = UILabel(frame: CGRect(x: 98, y: 60, width: 150, height: 20))
       userId.text = User1.id
       userId.textColor = .black
       userId.font = UIFont.systemFont(ofSize: 20)
       aheaderView.addSubview(userId)
       
       self.addviewBase()
       self.addstackView()
       
       tableView.addSubview(aheaderView)
       
      
       

    
      
       
//       let button2:UIButton = UIButton(type: .system)
//       button2.frame = CGRect(x: 300, y: 130, width: 30, height:30)
//       button2.setBackgroundImage(UIImage(named: "bianji"), for: .normal)
//       // button2.addTarget(self, action: Selector, for: .touchUpInside)
//       self.view.addSubview(button2)//编辑按钮
       
      
//       let button3:UIButton = UIButton(type: .system)
//       button3.frame = CGRect(x: 33, y: 170, width: 320, height:600)
//       button3.backgroundColor =  UIColor.white
//       button3.layer.masksToBounds = true
//       //设置圆角半径(宽度的一半)，显示成圆形。
//       button3.layer.cornerRadius = width/2
//       button3.layer.cornerRadius = 10
//       button3.layer.masksToBounds = true
//       self.view.addSubview(button3)//新的大button
//
        
//       let button10:UIButton = UIButton(type: .system)
//       button10.frame = CGRect(x: 290, y: 73, width: 25, height:25)
//       button10.setBackgroundImage(UIImage(named: "she"), for: .normal)
//       // button10.addTarget(self, action: Selector, for: .touchUpInside)
//       self.view.addSubview(button10)//设置图片
//
//
//
//       let button11:UIButton = UIButton(type: .system)
//       button11.frame = CGRect(x: 340, y: 73, width: 25, height:25)
//       button11.setBackgroundImage(UIImage(named: "tong"), for: .normal)
//
//
//
//       self.view.addSubview(button11)//系统通知图片
       
     
      
       //创建一个重用的单元格
       self.tableView.register(UITableViewCell.self,
                                forCellReuseIdentifier: "SwiftCell")
       let logout = UIButton(type: .system)
   //tableFooterView的宽度是不需要设置的，默认就是整个tableView的宽度
       logout.bounds = CGRect(x: 0, y: 0, width: 0, height: 50)
   //设置按钮颜色
       logout.backgroundColor = .white
       logout.setTitle("退出登陆", for: .normal)
       logout.setTitleColor(.red, for: .normal)
      
       self.tableView.tableFooterView = logout
    //增加底部额外滚动区域
       self.tableView.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 30, right: 0)
       self.view.addSubview(tableView)
       setupNavigationBar()
   }
    func addstackView(){
        //添加4个button
        var btns = [Btn]()
        for i in 0...3{
            let button = Btn()
            button.setTitle(titles[i], for: .normal)
            button.setTitleColor(.black, for: .normal)
            button.setImage(UIImage(named: images[i]), for: .normal)
            btns.append(button)

            btns[i].frame.size = CGSize(width: 100, height: 100)
//            btns[i].snp.makeConstraints { (make) -> Void in
//                make.width.equalTo(100)
//                make.height.equalTo(100)
//                   }
        }
        //将button添加到stackView
        stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        for i in 0..<btns.count{
            stackView.addArrangedSubview(btns[i])
        }
        stackView.frame = CGRect(x: 8, y: 4, width: width - 56, height: 100)
        viewBase.addSubview(stackView)
    }
    func addviewBase(){
        viewBase.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        viewBase.layer.cornerRadius = 10  //设置圆角弧度
        viewBase.frame = CGRect(x: 20, y: 100, width: width - 40, height: 104)
        aheaderView.addSubview(viewBase)

    }

    func InitDate(){
        //初始化数据
        self.articleNames =  [
            0:[String]([
                "私人医生",
                "信息",
                "零钱卡",
                "钱包",
                "待评价",
                ]),
            1:[String]([
                "意见反馈",
                "关于我们",
                
                ])
        ]
         
        self.articleHeaders = [
            "我的服务",
            "有关我们"
        ]
        
    }
   //在本例中，有2个分区
   func numberOfSections(in tableView: UITableView) -> Int {
       return self.articleHeaders.count
   }
    
   //返回表格行数（也就是返回控件数）
   func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
       let data = self.articleNames[section]
       return data!.count
   }
    
   // UITableViewDataSource协议中的方法，该方法的返回值决定指定分区的头部
   func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int)
       -> String? {
           return self.articleHeaders[section]
   }
 
   //创建各单元显示内容(创建参数indexPath指定的单元）
   func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
       -> UITableViewCell {
           //为了提供表格显示性能，已创建完成的单元需重复使用
           let identify:String = "SwiftCell"
           //同一形式的单元格重复使用，在声明时已注册
           var cell = tableView.dequeueReusableCell(withIdentifier: identify)
           if cell==nil {
               cell = UITableViewCell(style: .subtitle, reuseIdentifier: identify)
           }
           var data = self.articleNames[indexPath.section]
           cell?.textLabel?.text = data![indexPath.row]
           return cell!
           
   }
    
   override func didReceiveMemoryWarning() {
       super.didReceiveMemoryWarning()
   }
   

}
// MARK: -设置导航头部
extension MineController{
   
    private func setupNavigationBar(){
        // left NavgationBar
//        navigationItem.leftBarButtonItem = UIBarButtonItem.init(customView: UIImageView.init(image: UIImage.init(named: "logo")))
        // right NavigationBar
        let sheZhiItem = UIButton.init(frame: CGRect.init(x: 0, y: 0, width: 40, height: 40))
        sheZhiItem.setImage(UIImage.init(named: "Image_my_shezhi"), for: UIControl.State.normal)
        sheZhiItem.setImage(UIImage.init(named: "Image_my_shezhi_click"), for: UIControl.State.highlighted)
        sheZhiItem.addTarget(self, action: #selector(scanClick), for: UIControl.Event.touchUpInside)
        let xiaoXiItem = UIButton.init(frame: CGRect.init(x: 0, y: 0, width: 40, height: 40))
        xiaoXiItem.setImage(UIImage.init(named: "image_my_history"), for: UIControl.State.normal)
        xiaoXiItem.setImage(UIImage.init(named: "Image_my_history_click"), for: UIControl.State.highlighted)
        xiaoXiItem.addTarget(self, action: #selector(scanClick), for: UIControl.Event.touchUpInside)

        let btn = UIButton.init(frame: CGRect.init(x: 0, y: 0, width: 40, height: 40))
        btn.setImage(UIImage.init(named: "image_my_history"), for: UIControl.State.normal)
        btn.setImage(UIImage.init(named: "Image_my_history_click"), for: UIControl.State.highlighted)
        btn.addTarget(self, action: #selector(scanClick), for: UIControl.Event.touchUpInside)
        let historyItem = UIBarButtonItem.init(customView: btn)
        let she = UIBarButtonItem.init(customView: sheZhiItem)
        let xiao = UIBarButtonItem.init(customView: sheZhiItem)

        // 多种创建方式
//        navigationItem.rightBarButtonItems = [she,xiao,historyItem]
        
    }
    @objc private func scanClick(){
        print("二维码")
    }
}
