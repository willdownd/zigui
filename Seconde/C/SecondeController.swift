//
//  SecondeController.swift
//  ZiGui
//
//  Created by mac os on 2023/4/14.
//

import UIKit

class SecondeController: UIViewController,UITableViewDataSource,UITableViewDelegate {
    
    var dataSource = [[String:String]()]
    var tableView = UITableView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        tableView.frame = view.bounds
        tableView.backgroundColor = .orange
        view.addSubview(tableView)
        tableView.dataSource = self
        tableView.delegate = self
        
       
        dataSource = [
            
            ["name":"顺和养老院","sex":"3000-5000元","icon":"11.jpeg","birthday":"联系电话：010-23784673"],
            ["name":"怡养苑","sex":"3000-4400元","icon":"12.jpeg","birthday":"联系电话：010-18367293"],
            ["name":"青松老年公寓","sex":"5000-5500元","icon":"13.jpeg","birthday":"联系电话：010-28442946"],
            ["name":"万寿阳光","sex":"2000-3000元","icon":"14.jpeg","birthday":"联系电话：010-18324942"],
            ["name":"悦年颐养","sex":"5000-6000元","icon":"15.jpeg","birthday":"联系电话：2008-10-1"],
            ["name":"和睦之家养老公寓","sex":"3000-4400元","icon":"16.jpeg","birthday":"联系电话：010-13798293"]]
        
        tableView.reloadData()
        self.setupNavigationBar()
    }
    private func setupNavigationBar(){
        // left NavgationBar
        let btn = UIButton(frame: CGRect(x: 0, y: 0, width: 230, height: 40))
        btn.setImage(UIImage.init(named: "btn_sousuo_normal"), for: UIControl.State.normal)
        btn.setImage(UIImage.init(named: "btn_sousuo_selected"), for: UIControl.State.highlighted)
        btn.setTitle("搜索你想知道的内容", for: .normal)
        btn.setTitleColor(.gray, for: .normal)
        btn.backgroundColor = #colorLiteral(red: 0.937254902, green: 0.937254902, blue: 0.9607843137, alpha: 1)
        btn.layer.cornerRadius = 10
        
        btn.addTarget(self, action:#selector(loginConfrim), for:.touchUpInside)
        let Item1 = UIBarButtonItem.init(customView: btn)
        navigationItem.leftBarButtonItem = Item1
        
        //re
        let btn2 = UIButton(frame: CGRect(x: 0, y: 0, width: 40, height: 40))
        btn2.setImage(UIImage.init(named: "ditu"), for: UIControl.State.normal)
        
        btn2.addTarget(self, action:#selector(loginConfrim2), for:.touchUpInside)
        
        let Item2 = UIBarButtonItem.init(customView: btn2)
        navigationItem.rightBarButtonItem = Item2
      }
    @objc func loginConfrim2(){
        let h2Controller = SearchController()
        self.navigationController?.pushViewController(h2Controller, animated: true)
}
    @objc  func loginConfrim(){
          
          let hController = SearchController()
          self.navigationController?.pushViewController(hController, animated: true)
      }
    //MARK: UITableViewDataSource
    // cell的个数
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dataSource.count
    }
    // UITableViewCell
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellid = "testCellID"
        var cell:NewTableViewCell? = tableView.dequeueReusableCell(withIdentifier: cellid) as? NewTableViewCell
        if cell==nil {
            cell = NewTableViewCell(style: .subtitle, reuseIdentifier: cellid)
        }
        let dict:Dictionary = dataSource[indexPath.row]
        cell?.iconImv.image = UIImage(named: dict["icon"]!)
        cell?.userLabel.text = dict["name"]
        cell?.sexLabel.text = dict["sex"]
        cell?.birthdayLabel.text = dict["birthday"]
        return cell!
    }
    
    //MARK: UITableViewDelegate
    // 设置cell高度
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 130
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 20
    }
    // 选中cell后执行此方法
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print(indexPath.row)
    }
    }
