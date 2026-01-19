//
//  ViewController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit
import SnapKit

let kCount = 3

class HomeController: UIViewController, UIScrollViewDelegate {
    
    var stackView: UIStackView!
    var stackView2: UIStackView!
    var stackView3: UIStackView!
    
    var topScroll = UIScrollView()
    let lunBoTus = ["lun1","lun2","lun3"]
    
    var scroll = UIScrollView()
    var view1 = UIView()
    var viewBase = UIView()
    var lable1 = UILabel()
    var viewBase2 = UIView()
    
    var cellView1 = cellView()
    var cellViews = [cellView]()
    var tuiJian = UILabel()
    
    var bottomLable = UILabel()
    
    let images = ["zhaojigou","fulizhongxin","jiaofeizhongxin","bangzhuzhongxin"]
    let titles = ["找机构","福利中心","缴费中心","帮助中心"]
    
    let textTitles = ["吃虾皮，喝骨头汤可以补钙？专家辟谣：其实，这5物管用！","大蒜防癌、喝粥养胃......你被这些“生活常识”骗了多久？","得了类风湿关节炎，科学治疗看这里！","老年人多重用药，记住七项注意⚠️","官宣！这场景，可以不佩戴口罩"]
    let cellImages = ["cellImage1","cellImage2","cellImage3","cellImage4","cellImage5"]
    let pingLunNumbers = ["97","23","43","142","43"]
    let zanNumbers = ["143","53","342","531","234"]
    let times = ["3分钟前","4小时前","1天前","一周前","3月16日"]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        //添加scorllview
        self.addscrollView()
        //添加顶部背景
        self.addtopView()
        //添加选项viewBase
        self.addviewBase()
        //添加选项stackview
        self.addstackView()
        //添加掌上诊所view
        self.addviewBase2()
        //添加cellview
        self.addcellView()
      
    }
    func addcellView(){
        tuiJian.text = "热点推荐"
        tuiJian.font = .systemFont(ofSize: 16, weight: .black)
        scroll.addSubview(tuiJian)
        tuiJian.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(lable1)
            make.top.equalTo(viewBase2.snp_bottom).offset(15)
               }
        
        
        for i in 0..<textTitles.count{
            let cells = cellView(frame: CGRect(x: 20, y: 640+i*140, width: Int(view.frame.width) - 40, height: 130))
            cells.layer.cornerRadius = 10
            cells.layer.cornerRadius = 10
            cells.setImage(image: cellImages[i])
            cells.backgroundColor = .white
            cells.setText(title: textTitles[i])
            cells.setTime(title: times[i])
            cells.setPingLun(Image: "pinglun_normal", Number: pingLunNumbers[i])
            cells.setZan(Image: "zan_normal", Number: zanNumbers[i])
            cellViews.append(cells)
            scroll.addSubview(cellViews[i])
        }
        
        bottomLable.frame = CGRect(x: 20, y: 1350, width: self.view.frame.width, height: 30)
        bottomLable.textAlignment = .center
        bottomLable.text = "亲～已经到底了"
        bottomLable.textColor = .orange
        bottomLable.font = .systemFont(ofSize: 14)
        scroll.addSubview(bottomLable)
        
    }
    func addviewBase2(){
        viewBase2.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        viewBase2.layer.cornerRadius = 10  //设置圆角弧度
        scroll.addSubview(viewBase2)
        viewBase2.snp.makeConstraints { (make) -> Void in
            make.width.equalTo(viewBase)
            make.height.equalTo(260)
            make.left.equalTo(viewBase)
            make.top.equalTo(viewBase.snp_bottom).offset(20)
               }
        
        lable1.text = "掌上诊所"
        lable1.font = .systemFont(ofSize: 16, weight: .black)
        viewBase2.addSubview(lable1)
        lable1.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(viewBase2).offset(8)
            make.top.equalTo(viewBase2).offset(10)
               }
        
        let guWenBtn = Btn2()
        guWenBtn.setTitle("福寿顾问", for: .normal)
        guWenBtn.setImage(UIImage(named: "fushouguwen"), for: .normal)
        guWenBtn.backgroundColor = #colorLiteral(red: 0.9333333333, green: 0.9921568627, blue: 0.9803921569, alpha: 1)
        guWenBtn.setTitleColor(.black, for: .normal)
        guWenBtn.layer.cornerRadius = 10
        guWenBtn.snp.makeConstraints { (make) -> Void in
            make.width.equalTo((viewBase.frame.width-26)/2)
            make.height.equalTo(100)
               }
        
        let woDeZiXun = Btn2()
        woDeZiXun.setTitle("我的咨询", for: .normal)
        woDeZiXun.setImage(UIImage(named: "wodezixun"), for: .normal)
        woDeZiXun.backgroundColor = #colorLiteral(red: 0.9302697214, green: 0.9058823529, blue: 1, alpha: 1)
        woDeZiXun.setTitleColor(.black, for: .normal)
        woDeZiXun.layer.cornerRadius = 10
        woDeZiXun.snp.makeConstraints { (make) -> Void in
            make.width.equalTo((viewBase.frame.width-26)/2)
            make.height.equalTo(100)
               }
        
        //将button添加到stackView
        stackView2 = UIStackView()
        stackView2.axis = .horizontal
        stackView2.spacing = 10
        stackView2.distribution = .fillEqually
        stackView2.addArrangedSubview(guWenBtn)
        stackView2.addArrangedSubview(woDeZiXun)
        viewBase2.addSubview(stackView2)
        stackView2.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(viewBase2).offset(8)
            make.right.equalTo(viewBase2).offset(-8)
            make.top.equalTo(lable1.snp_bottom).offset(10)
               }
        let jianKangZhiDao = Btn2()
        jianKangZhiDao.setTitle("健康指导", for: .normal)
        jianKangZhiDao.setImage(UIImage(named: "jiankangzhidao1"), for: .normal)
        jianKangZhiDao.backgroundColor = #colorLiteral(red: 0.9882352941, green: 0.9882352941, blue: 0.9058823529, alpha: 1)
        jianKangZhiDao.setTitleColor(.black, for: .normal)
        jianKangZhiDao.layer.cornerRadius = 10
        jianKangZhiDao.snp.makeConstraints { (make) -> Void in
            make.width.equalTo((viewBase.frame.width-26)/2)
            make.height.equalTo(100)
               }
        let zhaoYiSheng = Btn2()
        zhaoYiSheng.setTitle("找医生", for: .normal)
        zhaoYiSheng.setImage(UIImage(named: "zhaoyisheng"), for: .normal)
        zhaoYiSheng.backgroundColor = #colorLiteral(red: 1, green: 0.9411764706, blue: 0.9058823529, alpha: 1)
        zhaoYiSheng.setTitleColor(.black, for: .normal)
        zhaoYiSheng.layer.cornerRadius = 10
        zhaoYiSheng.snp.makeConstraints { (make) -> Void in
            make.width.equalTo((viewBase.frame.width-26)/2)
            make.height.equalTo(100)
               }
        //将button添加到stackView
        stackView3 = UIStackView()
        stackView3.axis = .horizontal
        stackView3.spacing = 10
        stackView3.distribution = .fillEqually
        stackView3.addArrangedSubview(jianKangZhiDao)
        stackView3.addArrangedSubview(zhaoYiSheng)
        viewBase2.addSubview(stackView3)
        stackView3.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(viewBase2).offset(8)
            make.right.equalTo(viewBase2).offset(-8)
            make.top.equalTo(stackView2.snp_bottom).offset(10)
               }
    }
    //   1.添加UIScrollView
    func addscrollView(){
        scroll.backgroundColor = #colorLiteral(red: 0.937254902, green: 0.937254902, blue: 0.9607843137, alpha: 1)
        scroll.frame = self.view.frame
        scroll.showsVerticalScrollIndicator = true//隐藏垂直滚动条
        let size = scroll.frame.size
        scroll.contentSize = CGSize(width: 0, height: Int(size.height)*2-230)   //内容尺寸
        scroll.isPagingEnabled = false  //不分页
        scroll.delegate = self
        scroll.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)   //增加额外滚动范围
        self.view.addSubview(scroll)
    }
    
    func addtopView(){
        
        view1.isUserInteractionEnabled = true
        scroll.addSubview(view1)
        view1.snp.makeConstraints { (make) -> Void in
            make.width.equalTo(self.view.bounds.width)
            make.height.equalTo(self.view.bounds.height/5)
            make.left.equalTo(0)
            make.top.equalTo(0)
               }
        
        //添加水平ScrollView
        topScroll.frame = CGRect(x: 0, y: 0, width: self.view.frame.width, height: self.view.bounds.height/5)
//        topScroll.showsVerticalScrollIndicator = true//隐藏垂直滚动条
        let size1 = topScroll.frame.size
        topScroll.contentSize = CGSize(width: Int(size1.width)*kCount, height: 0)   //内容尺寸
        topScroll.isPagingEnabled = true  //分页
        topScroll.delegate = self
        topScroll.contentInset = UIEdgeInsets(top: 0, left: 0, bottom: 20, right: 0)   //增加额外滚动范围
        view1.addSubview(topScroll)
        
        //添加图片
        for index in 0..<kCount{
            let imageview = UIImageView()
            //            显示图片
            imageview.image = UIImage(named: lunBoTus[index])
            imageview.frame = CGRect(x: CGFloat(index)*size1.width, y: 0, width: size1.width, height: size1.height)
            imageview.isUserInteractionEnabled = true
            topScroll.addSubview(imageview)
        }
        
    }
    func addviewBase(){
        viewBase.backgroundColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        viewBase.layer.cornerRadius = 10  //设置圆角弧度
        self.view.addSubview(viewBase)
        viewBase.snp.makeConstraints { (make) -> Void in
            make.height.equalTo(120)
            make.left.equalTo(view).offset(20)
            make.right.equalTo(view).offset(-20)
            make.top.equalTo(view1.snp_bottom).offset(20)
               }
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
            
            btns[i].snp.makeConstraints { (make) -> Void in
                make.width.equalTo(100)
                make.height.equalTo(100)
                   }
        }
        //将button添加到stackView
        stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.spacing = 10
        stackView.distribution = .fillEqually
        for i in 0..<btns.count{
            stackView.addArrangedSubview(btns[i])
        }
        viewBase.addSubview(stackView)
        stackView.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(viewBase).offset(8)
            make.right.equalTo(viewBase).offset(-8)
            make.centerY.equalTo(viewBase).offset(8)
               }
    }
    
    
}

