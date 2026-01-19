//
//  SearchController.swift
//  ZiGui
//
//  Created by kys-10 on 2023/4/26.
//

//
//  SearchController.swift
//  ZhiNong
//
//  Created by kys-10 on 2023/2/27.
//

import UIKit

class SearchController: UIViewController {
    //展示列表
       var tableView: UITableView!
        
       //搜索控制器
       var countrySearchController = UISearchController()
        
       //原始数据集
       let schoolArray = ["热门农具","如何更好的使用农药","玉米和小麦常见病虫害","论一个好的经销商优势"  ]
        
       //搜索过滤后的结果集
       var searchArray:[String] = [String](){
           didSet  {self.tableView.reloadData()}
       }
        
       override func viewDidLoad() {
           super.viewDidLoad()
            
           //创建表视图
           let tableViewFrame = CGRect(x: 0, y: -20, width: self.view.frame.width,
                                       height: self.view.frame.height-20)
           self.tableView = UITableView(frame: tableViewFrame, style:.plain)
           self.tableView!.delegate = self
           self.tableView!.dataSource = self
           //创建一个重用的单元格
           self.tableView!.register(UITableViewCell.self,
                                         forCellReuseIdentifier: "MyCell")
           self.view.addSubview(self.tableView!)
            
           //配置搜索控制器
           self.countrySearchController = ({
               let controller = UISearchController(searchResultsController: nil)
               controller.searchResultsUpdater = self
               controller.hidesNavigationBarDuringPresentation = false
               controller.dimsBackgroundDuringPresentation = false
               controller.searchBar.searchBarStyle = .minimal
               controller.searchBar.sizeToFit()
               self.tableView.tableHeaderView = controller.searchBar
                
               return controller
           })()
       }
        
       override func viewDidAppear(_ animated: Bool) {
           super.viewDidAppear(true)
           self.tableView.reloadData()
       }
        
       override func didReceiveMemoryWarning() {
           super.didReceiveMemoryWarning()
       }
    


}
extension SearchController: UITableViewDataSource
{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if self.countrySearchController.isActive {
            return self.searchArray.count
        } else {
            return self.schoolArray.count
        }
    }
     
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath)
        -> UITableViewCell {
        //为了提供表格显示性能，已创建完成的单元需重复使用
        let identify:String = "MyCell"
        //同一形式的单元格重复使用，在声明时已注册
        let cell = tableView.dequeueReusableCell(withIdentifier: identify,
                                                 for: indexPath)
         
        if self.countrySearchController.isActive {
            cell.textLabel?.text = self.searchArray[indexPath.row]
            return cell
        } else {
            cell.textLabel?.text = self.schoolArray[indexPath.row]
            return cell
        }
    }
}
 
extension SearchController: UITableViewDelegate
{
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
 
extension SearchController: UISearchResultsUpdating
{
    //实时进行搜索
    func updateSearchResults(for searchController: UISearchController) {
        self.searchArray = self.schoolArray.filter { (school) -> Bool in
            return school.contains(searchController.searchBar.text!)
        }
    }
}
