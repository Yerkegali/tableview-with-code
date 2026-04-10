//
//  TableViewController.swift
//  tableView-with-code
//
//  Created by Yerkegali Abubakirov on 10.04.2026.
//

import UIKit

struct Film {
    var name: String
    var imageName: String
    var description: String
}

class TableViewController: UITableViewController {

    var filmsArray = [Film(name: "Gladiator", imageName: "gladiator", description: "Римский генерал Максимус становится рабом после предательства императора. Он становится гладиатором и пытается отомстить за свою семью и восстановить честь. \n\nГлавные актёры: \nRussell Crowe \nJoaquin Phoenix \nConnie Nielsen \nOliver Reed"),
                      Film(name: "Fast & Furious", imageName: "fast", description: "Серия фильмов про уличные гонки, криминал и команду друзей во главе с Домиником Торетто.\n\nГлавные актёры:\nVin Diesel\nPaul Walker\nMichelle Rodriguez\nDwayne Johnson"),
                      Film(name: "National treasure", imageName: "natTreas", description: "Охотник за сокровищами Бенджамин Франклин Гейтс ищет тайное сокровище, спрятанное отцами-основателями США. \n\nГлавные актёры:\nNicolas Cage\nDiane Kruger\nJustin Bartha\nSean Bean"),
                      Film(name: "Harry Potter", imageName: "harryPotter", description: "История мальчика-волшебника Гарри Поттера, который учится в школе магии Хогвартс и сражается с тёмным магом Волан-де-Мортом. \n\nГлавные актёры: \nDaniel Radcliffe \nEmma Watson \nRupert Grint \nAlan Rickman"),
                      Film(name: "Narnia", imageName: "narnia", description: "Четверо детей находят волшебный мир Нарнии через шкаф и помогают спасти его от злой Белой Колдуньи. \n\nГлавные актёры: \nGeorgie Henley \nSkandar Keynes \nWilliam Moseley \nTilda Swinton")]
    
    override func viewDidLoad() {
        
        super.viewDidLoad()

        view.backgroundColor = .white
        
        tableView.register(TableViewCell.self, forCellReuseIdentifier: "cell")
        
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return filmsArray.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! TableViewCell

        cell.configureCell(film: filmsArray[indexPath.row])
        
        return cell
    }
    
    
    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 94
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = ViewController()
        vc.film = filmsArray[indexPath.row]
        navigationController?.pushViewController(vc, animated: true)
    }

}
