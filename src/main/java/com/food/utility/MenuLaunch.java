package com.food.utility;


import java.util.List;
import java.util.Scanner;

import com.food.DAOImplemention.MenuDAO_IMP;
import com.food.Model.Menu;

public class MenuLaunch {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);
		MenuDAO_IMP dao = new MenuDAO_IMP();

		char choice;

		do {

			System.out.println("\n========== MENU ==========");
			System.out.println("1. Add Menu Item");
			System.out.println("2. Get Menu Item");
			System.out.println("3. Update Menu Item");
			System.out.println("4. Delete Menu Item");
			System.out.println("5. Display Menu By Restaurant");
			System.out.println("6. Display All Menu Items");
			System.out.print("Enter Your Choice : ");

			int option = sc.nextInt();
			sc.nextLine();

			switch (option) {

			// -------------------- Add Menu --------------------
			case 1:

				System.out.print("Enter Restaurant ID : ");
				int restaurantId = sc.nextInt();
				sc.nextLine();

				System.out.print("Enter Item Name : ");
				String itemName = sc.nextLine();

				System.out.print("Enter Description : ");
				String description = sc.nextLine();

				System.out.print("Enter Price : ");
				double price = sc.nextDouble();

				System.out.print("Enter Rating : ");
				float rating = sc.nextFloat();
				sc.nextLine();
				
				System.out.print("Enter Image Path : ");
				String image = sc.nextLine();
				
				System.out.print("Enter category : ");
				String category = sc.nextLine();


				

				Menu menu = new Menu(0, restaurantId, itemName, description,
						price, rating, image ,category);

				dao.addMenu(menu);

				break;

			// -------------------- Get Menu --------------------

			case 2:

				System.out.print("Enter Menu ID : ");
				int menuId = sc.nextInt();

				Menu m = dao.getMenu(menuId);

				if (m != null) {
					System.out.println(m);
				} else {
					System.out.println("Menu Item Not Found.");
				}

				break;

			// -------------------- Update Menu --------------------

			case 3:

				System.out.print("Enter Menu ID : ");
				int updateId = sc.nextInt();
				sc.nextLine();

				Menu updateMenu = dao.getMenu(updateId);

				if (updateMenu != null) {

					System.out.print("Enter New Item Name : ");
					updateMenu.setItemName(sc.nextLine());

					System.out.print("Enter New Description : ");
					updateMenu.setDescription(sc.nextLine());

					System.out.print("Enter New Price : ");
					updateMenu.setPrice(sc.nextDouble());

					System.out.print("Enter New Rating : ");
					updateMenu.setRating(sc.nextFloat());
					sc.nextLine();

					System.out.print("Enter New Image : ");
					updateMenu.setImage(sc.nextLine());

					

					dao.updateMenu(updateMenu);

				} else {

					System.out.println("Menu Item Not Found.");

				}

				break;

			// -------------------- Delete Menu --------------------

			case 4:

				System.out.print("Enter Menu ID : ");
				int deleteId = sc.nextInt();

				dao.deleteMenu(deleteId);

				break;

			// -------------------- Display Restaurant Menu --------------------

			case 5:

				System.out.print("Enter Restaurant ID : ");
				int restId = sc.nextInt();

				List<Menu> restaurantMenu = dao.getAllMenuByRestaurant(restId);

				if (restaurantMenu.isEmpty()) {

					System.out.println("No Menu Found.");

				} else {

					for (Menu item : restaurantMenu) {
						System.out.println(item);
					}
				}

				break;

			// -------------------- Display All Menu --------------------

			case 6:

				List<Menu> allMenu = dao.getAllMenu();

				if (allMenu.isEmpty()) {

					System.out.println("No Menu Items Found.");

				} else {

					for (Menu item : allMenu) {
						System.out.println(item);
					}
				}

				break;

			default:

				System.out.println("Invalid Choice!");

			}

			System.out.print("\nDo you want to perform another operation? (Y/N): ");
			choice = sc.next().charAt(0);
			sc.nextLine();

		} while (choice == 'Y' || choice == 'y');

		System.out.println("\nThank You! Visit Again.");

		sc.close();
	}
}
