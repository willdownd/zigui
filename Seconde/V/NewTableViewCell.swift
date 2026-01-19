//
//  NewTableViewCell.swift
//  ZiGui
//
//  Created by kys-10 on 2023/4/24.
//

import UIKit

class NewTableViewCell: UITableViewCell {
    
       let width:CGFloat = UIScreen.main.bounds.width
       var userLabel:UILabel!      // 名字
       var birthdayLabel:UILabel!  // 出生日期
       var sexLabel:UILabel!       // 性别
       var iconImv:UIImageView!    // 头像
       
       var button:UIButton!
           

       override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
           super.init(style: style, reuseIdentifier: reuseIdentifier)
           
           // 头像
           iconImv = UIImageView(frame: CGRect(x: 10, y: 10, width:90, height: 120))
           iconImv.layer.masksToBounds = true
           iconImv.layer.cornerRadius = 22.0
           
           // 名字
           userLabel = UILabel(frame: CGRect(x: 130, y: 18, width: 180, height: 20))
           userLabel.textColor = UIColor.black
           userLabel.font = UIFont.boldSystemFont(ofSize: 15)
           userLabel.textAlignment = .left
           
           // 性别
           sexLabel = UILabel(frame: CGRect(x: 135, y: 230, width: 50, height: 13))
           sexLabel.textColor = UIColor.systemRed
           sexLabel.font = UIFont.systemFont(ofSize: 13)
           sexLabel.textAlignment = .left
           
           // 出生日期
           birthdayLabel = UILabel(frame: CGRect(x: 250, y: 100, width: width-94, height: 13))
           birthdayLabel.textColor = UIColor.orange
           birthdayLabel.text = "全国包邮，退货运费险"
           
           birthdayLabel.font = UIFont.systemFont(ofSize: 13)
           birthdayLabel.textAlignment = .left
           
           contentView.addSubview(iconImv)
           contentView.addSubview(userLabel)
           contentView.addSubview(sexLabel)
           contentView.addSubview(birthdayLabel)
       }
    
       required init?(coder aDecoder: NSCoder) {
           fatalError("init(coder:) has not been implemented")
       }
       
       override func awakeFromNib() {
           super.awakeFromNib()
       }
    
       override func setSelected(_ selected: Bool, animated: Bool) {
           super.setSelected(selected, animated: animated)
       }
   }

