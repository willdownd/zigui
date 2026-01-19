//
//  cellView.swift
//  ZiGui
//
//  Created by mac os on 2023/4/21.
//

import UIKit
import SnapKit

class cellView: UIView {
//    var stackView = UIStackView()
    var imageView = UIImageView()
    var textLable = UILabel()
    var timeLable = UILabel()
    var pinglunBtn = UIButton()
    var zanBtn = UIButton()
    
    //获取视图的宽和高
    var _height = CGFloat()
    var _width = CGFloat()
    
    override init(frame: CGRect){
        super.init(frame: frame)
        _height = frame.height
        _width = frame.width
    }
    func setZan(Image: String, Number: String){
        zanBtn.setImage(UIImage(named: Image), for: .normal)
        zanBtn.setTitle(Number, for: .normal)
        zanBtn.titleLabel?.font = .systemFont(ofSize: 12)
        zanBtn.setTitleColor(.gray, for: .normal)
        addSubview(zanBtn)
        zanBtn.snp.makeConstraints { (make) -> Void in
            make.right.equalTo(self).offset(-10)
            make.width.equalTo(45)
            make.bottom.equalTo(imageView)
            make.height.equalTo(20)
               }
    }
    func setPingLun(Image: String, Number: String){
        pinglunBtn.setImage(UIImage(named: Image), for: .normal)
        pinglunBtn.setTitle(Number, for: .normal)
        pinglunBtn.titleLabel?.font = .systemFont(ofSize: 12)
        pinglunBtn.setTitleColor(.gray, for: .normal)
        addSubview(pinglunBtn)
        pinglunBtn.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(timeLable.snp_right).offset(40)
            make.width.equalTo(45)
            make.bottom.equalTo(imageView)
            make.height.equalTo(20)
               }
    }
    func setTime(title: String){
        timeLable.text = title
        timeLable.numberOfLines = 0
        timeLable.textColor = .gray
        timeLable.font = .systemFont(ofSize: 12)
        addSubview(timeLable)
//        timeLable.frame = CGRect(x: self.frame.width/3+18, y: _height, width: 20, height: 12)
        timeLable.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(textLable)
            make.width.equalTo(70)
            make.bottom.equalTo(imageView)
            make.height.equalTo(20)
               }
        
    }
    func setText(title: String){
        textLable.text = title
        textLable.numberOfLines = 0
        textLable.font = .systemFont(ofSize: 16)
        textLable.textColor = .black
        addSubview(textLable)
//        textLable.frame = CGRect(x: self.frame.width/3+18, y: 10, width: self.frame.width*2/3-18, height: 40)
        textLable.snp.makeConstraints { (make) -> Void in
            make.left.equalTo(imageView.snp_right).offset(8)
            make.right.equalTo(self)
            make.top.equalTo(imageView)
            make.height.equalTo(60)
               }
    }
    func setImage(image: String){
        imageView.image = UIImage(named: image)
        addSubview(imageView)
//        imageView.frame = CGRect(x: 8, y: 10, width: self.frame.width/3, height: _height-20)
        imageView.snp.makeConstraints { (make) -> Void in
            make.width.equalTo(self.frame.width/3)
            make.left.equalTo(self).offset(8)
            make.top.equalTo(self).offset(10)
            make.bottom.equalTo(self).offset(-10)
               }
    }
    
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
