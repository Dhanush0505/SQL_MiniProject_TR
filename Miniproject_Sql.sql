Create database Booking_Catalog;
use Booking_Catalog;

Create table Publishers (
  Publisher_Id int primary key,
  Publisher_Name Varchar(50) Not null
);

Insert into Publishers Values
(101, 'Penguin Random House'),
(102, 'HarperCollins'),
(103, 'Simon & Schuster'),
(104, 'Hachette Book Group'),
(105, 'Macmillan Publishers');


Create Table Categories (
  Category_Id Int primary key,
  Category_Name Varchar(50) not null
);

insert into Categories values
(201, 'Thriller'),
(202, 'Self-Help'),
(203, 'Memoir'),
(204, 'Fiction'),
(205, 'Biography');

Create table Books (
  Book_id Int primary key,
  Title Varchar(50) not null,
  ISBN Bigint Unique not null,
  Publication_year Year not null,
  Publisher_Id Int,
  Category_Id Int,
  Author_Name Varchar(40) not null Check (Author_Name <> ''),
  Foreign key (Publisher_Id) References Publishers(Publisher_Id) on delete cascade,
  Foreign key (Category_Id) References Categories(Category_Id) on delete cascade
);
insert into Books values
(1, 'The Silent Patient', 9781250301697, 2019, 101, 201, 'Alex Michaelides'),
(2, 'Atomic Habits', 9780735211292, 2018, 102, 202, 'James Clear'),
(3, 'Educated', 9780399590504, 2018, 103, 203, 'Tara Westover'),
(4, 'The Midnight Library', 9780525559474, 2020, 104, 204, 'Matt Haig'),
(5, 'Becoming', 9781524763138, 2018, 105, 205, 'Michelle Obama');

Insert into Books (Book_id, Title, ISBN, Publication_year, Publisher_Id, Category_Id, Author_Name)
values
(6, 'The Girl on the Train', 9781594634024, 2015, 101, 201, 'Paula Hawkins'),
(7, 'Deep Work', 9781455586691, 2016, 102, 202, 'Cal Newport'),
(8, 'The Power of Habit', 9780812981605, 2012, 102, 202, 'Charles Duhigg'),
(9, 'Behind Closed Doors', 9781250097637, 2016, 101, 201, 'B.A. Paris'),
(10, 'Before She Knew Him', 9780062838092, 2019, 101, 201, 'Peter Swanson');

Create table Users (
  User_Id Int primary key,
  Username Varchar(40) not null,
  Email Varchar(40) unique not null,
  Phone_Number Bigint Unique not null
);

insert into Users values
(1, 'alice', 'alice@example.com', 9876543210),
(2, 'bob', 'bob@example.com', 9876543211),
(3, 'charlie', 'charlie@example.com', 9876543212),
(4, 'david', 'david@example.com', 9876543213),
(5, 'eve', 'eve@example.com', 9876543214);

Create table Borrowings (
  Borrow_Id int primary key,
  User_Id int,
  Book_Id int,
  Borrow_Date date not Null,
  Return_Date date not Null,
  Foreign key (User_Id) References Users(User_Id) on delete cascade,
  Foreign key (Book_Id) References Books(Book_Id) on delete cascade
);

insert into Borrowings Values
(1, 1, 1, '2025-11-01', '2025-11-15'),
(2, 2, 3, '2025-11-02', '2025-11-16'),
(3, 3, 2, '2025-11-03', '2025-11-17'),
(4, 4, 4, '2025-11-04', '2025-11-18');

Insert Into Borrowings (Borrow_Id, User_Id, Book_Id, Borrow_Date, Return_Date)
Values
(6, 1, 2, '2025-11-10', '2025-11-20'),  
(7, 2, 1, '2025-11-11', '2025-11-21'), 
(8, 3, 3, '2025-11-12', '2025-11-22'),  
(9, 4, 4, '2025-11-13', '2025-11-23'), 
(10, 1, 3, '2025-11-14', '2025-11-24');


select * from Books;
select * from Publishers;
select * from Categories;
select * from Users;
select * from Borrowings;

select Categories.Category_Name, count(books.Book_id) as Count from Books
 join Categories on Categories.Category_Id = Books.Category_Id Group by 
 Categories.Category_Name having count(books.Book_Id)>1;
 
select Books.Title, Publishers.Publisher_Name from Books 
  join Publishers on Publishers.publisher_id = Books.Publisher_Id  
  Order By books.Publication_year desc;
  
select Users.username from Users join Borrowings on
     Users.User_Id = Borrowings.User_Id group by Users.UserName having count(Borrowings.user_Id)>1;
     
Select Book_Id, Books.title as Title, ISBN, Author_Name , Publication_year from Books where Book_Id in 
(select Book_Id from Borrowings where Borrow_Id in 
(select Borrow_Id from Borrowings Where Borrowings.User_Id = 
(Select User_Id from Users where Username = "alice")));

select Publishers.Publisher_Name, count(Books.Book_id) as "No. of Books" from Publishers 
         join Books on Publishers.Publisher_Id = Books.Publisher_Id group by Publishers.Publisher_Name
         order by Publishers.Publisher_Name asc;