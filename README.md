**Live demo:** https://cautious-cod-r7r94grq667fxjwg-8080.app.github.dev/FoodHub.jsp
*(Runs in GitHub Codespaces, so it works only while the Codespace is running and port 8080 is set to Public.)*

> **Note:** the updated website and the guide below apply to the [`live-ready` branch](https://github.com/nagarb96/Academic-Project-FoodHub/tree/live-ready). The code on `master` is the original version.

# Food Course Ordering System

✅ Academic project created during NIIT Software Engineering program.  
✅ UI fully designed by me (HTML/CSS/JavaScript)  
✅ Backend functionality (cart & checkout) developed with guidance from instructor.

## 🛠 Tech Stack
- Frontend: HTML, CSS, JavaScript
- Backend: Java (Training-based implementation)

## 🎯 Key Contributions (MY PART)
- Complete UI design
- Navigation flow
- Product listing pages
- Responsive layout

## 📌 Status
This is an academic learning project and not actively maintained.

## About This Project
This project was created by Brijesh Nagar while doing the NIIT Software Engineering course, with the help of a teacher. I learned a lot of things in this project about how things work.

## FoodHub guide

### 1. How the website works

```
Browser  ->  Tomcat (JSP pages and Java servlets)  ->  MySQL database "ecomm"
                                                   ->  Cloudinary (product images)
```

| Database table | Holds |
|---|---|
| `user` | Accounts and their role (`ROLE_USER` or `ROLE_ADMIN`) |
| `category` | Menu categories |
| `products` | Name, price, description, category, image address |
| `cart` | What each user has in their cart |

### 2. What a customer does

1. **Sign Up**, then **Login**.
2. Open **Menu**, choose a tab or search, then click **Buy**.
3. Pick a quantity and click **Add to Cart**.
4. In **Cart**, delete items or click **Confirm**.

Confirm empties the cart and shows a thank-you page. No order is saved and no payment is taken. The Contact Us form is a demo and sends nothing.

### 3. What the admin does

Log in with the admin account, then type the page name after your site address. There are no navbar links to these pages.

| Page | Use |
|---|---|
| `/AddProduct.jsp` | Add a product (needs `CLOUDINARY_URL` for the image) |
| `/Viewproduct.jsp` | Edit or delete products |
| `/AddCategory.jsp` | Add a category |
| `/ViewCategories.jsp` | Edit or delete categories |
| `/viewuser.jsp` | Edit or delete users |

- The Menu has tabs for **Meals**, **Beverages** and **Desserts**. Use these exact category names. **Popular** shows every product.
- Editing a product without choosing a new image keeps the old one.
- The **Invert** button changes a user's active flag, but login does not check it, so it does not block anyone.

### 4. Run it on your PC (XAMPP)

The address is http://localhost:8080/FoodHub/FoodHub.jsp. MySQL and Tomcat must both be running.

Tomcat runs a built copy in `C:\xampp\tomcat\webapps\FoodHub`. Saving a file in VS Code does not change the site until that copy is updated.

### 5. Run it in GitHub Codespaces

Open your existing Codespace from https://github.com/codespaces, then:

```bash
docker start db web
```

Set port 8080 to **Public** in the **Ports** tab if other people need the link. Stop the Codespace when you finish.

#### Update the site after a code change

Push the change to the `live-ready` branch, then in the Codespace:

```bash
git pull
docker build -t foodhub .
docker rm -f web
docker run -d --name web --network foodhub -p 8080:8080 -e DB_URL="jdbc:mysql://db:3306/ecomm?useSSL=false" -e DB_USER=root -e DB_PASSWORD=demo-db-pass -e CLOUDINARY_URL="cloudinary://API_KEY:API_SECRET@CLOUD_NAME" foodhub
```

Replace the Cloudinary placeholders in the terminal only. If `git pull` complains about `ecomm-setup.sql`, run `git stash`, then `git pull` again.

#### Back up the data

```bash
docker exec db mysqldump -uroot -pdemo-db-pass ecomm > backup.sql
```

The backup contains user passwords. Download it and do not commit it.

### 6. If something goes wrong

| Problem | Check |
|---|---|
| Link does not open | Is the Codespace running? Run `docker start db web` |
| Error page | `docker logs web --tail 30` |
| Menu is empty | Load the data: `docker exec -i db mysql -uroot -pdemo-db-pass < ecomm-setup.sql` |
| "403 Forbidden" | Log in as admin |
| Adding a product fails | Check `CLOUDINARY_URL` |

### 7. Safety rules

- Never write passwords or keys into the code or commit them.
- Passwords are stored as plain text, so use only throwaway passwords on this site.
- Change the demo admin password before sharing a public link.

### 8. Ideas to add next

Hashed passwords, an admin menu in the navbar, saved order history, changing quantity in the cart, and a working contact form.

