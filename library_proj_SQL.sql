-- create the database
drop database if exists library_db;
create database library_db;
use library_db;

-- create the tables
create table tbl_publisher (
  publisher_PublisherName varchar(255) primary key,
  publisher_PublisherAddress text,
  publisher_PublisherPhone varchar(50)
);

create table tbl_book (
  book_BookID int primary key,
  book_Title varchar(255),
  book_PublisherName varchar(255),
  foreign key (book_PublisherName) references tbl_publisher(publisher_PublisherName)
);

create table tbl_book_authors (
  book_authors_AuthorID int primary key auto_increment,
  book_authors_BookID int,
  book_authors_AuthorName varchar(255),
  foreign key (book_authors_BookID) references tbl_book(book_BookID)
);

create table tbl_library_branch (
  library_branch_BranchID int primary key auto_increment,
  library_branch_BranchName varchar(255),
  library_branch_BranchAddress text
);

create table tbl_book_copies (
  book_copies_CopiesID int primary key auto_increment,
  book_copies_BookID int,
  book_copies_BranchID int,
  book_copies_No_Of_Copies int,
  foreign key (book_copies_BookID) references tbl_book(book_BookID),
  foreign key (book_copies_BranchID) references tbl_library_branch(library_branch_BranchID)
);

create table tbl_borrower (
  borrower_CardNo int primary key,
  borrower_BorrowerName varchar(255),
  borrower_BorrowerAddress text,
  borrower_BorrowerPhone varchar(50)
);

create table tbl_book_loans (
  book_loans_LoansID int primary key auto_increment,
  book_loans_BookID int,
  book_loans_BranchID int,
  book_loans_CardNo int,
  book_loans_DateOut date,
  book_loans_DueDate date,
  foreign key (book_loans_BookID) references tbl_book(book_BookID),
  foreign key (book_loans_BranchID) references tbl_library_branch(library_branch_BranchID),
  foreign key (book_loans_CardNo) references tbl_borrower(borrower_CardNo)
);

-- insert data into publisher
insert into tbl_publisher (publisher_PublisherName, publisher_PublisherAddress, publisher_PublisherPhone) values
('DAW Books', '375 Hudson Street, New York, NY 10014', '212-366-2000'),
('Viking', '375 Hudson Street, New York, NY 10014', '212-366-2000'),
('Signet Books', '375 Hudson Street, New York, NY 10014', '212-366-2000'),
('Chilton Books', 'Not Available', 'Not Available'),
('George Allen & Unwin', '83 Alexander Ln, Crows Nest NSW 2065, Australia', '-8466'),
('Alfred A. Knopf', 'The Knopf Doubleday Group Domestic Rights, 1745 Broadway, New York, NY 10019', '212-940-7390'),
('Bloomsbury', 'Bloomsbury Publishing Inc., 1385 Broadway, 5th Floor, New York, NY 10018', '212-419-5300'),
('Shinchosa', 'Oga Bldg. 8, 2-5-4 Sarugaku-cho, Chiyoda-ku, Tokyo 101-0064 Japan', '-12006'),
('Harper and Row', 'HarperCollins Publishers, 195 Broadway, New York, NY 10007', '212-207-7000'),
('Pan Books', '175 Fifth Avenue, New York, NY 10010', '646-307-5745'),
('Chalto & Windus', '375 Hudson Street, New York, NY 10014', '212-366-2000'),
('Harcourt Brace Jovanovich', '3 Park Ave, New York, NY 10016', '212-420-5800'),
('W.W. Norton', 'W. W. Norton & Company, Inc., 500 Fifth Avenue, New York, New York 10110', '212-354-5500'),
('Scholastic', '557 Broadway, New York, NY 10012', '800-724-6527'),
('Bantam', '375 Hudson Street, New York, NY 10014', '212-366-2000'),
('Picador USA', '175 Fifth Avenue, New York, NY 10010', '646-307-5745');

-- insert data into book
insert into tbl_book (book_BookID, book_Title, book_PublisherName) values
(1, 'The Name of the Wind', 'DAW Books'),
(2, 'It', 'Viking'),
(3, 'The Green Mile', 'Signet Books'),
(4, 'Dune', 'Chilton Books'),
(5, 'The Hobbit', 'George Allen & Unwin'),
(6, 'Eragon', 'Alfred A. Knopf'),
(7, 'A Wise Mans Fear', 'DAW Books'),
(8, 'Harry Potter and the Philosophers Stone', 'Bloomsbury'),
(9, 'Hard Boiled Wonderland and The End of the World', 'Shinchosa'),
(10, 'The Giving Tree', 'Harper and Row'),
(11, 'The Hitchhikers Guide to the Galaxy', 'Pan Books'),
(12, 'Brave New World', 'Chalto & Windus'),
(13, 'The Princess Bride', 'Harcourt Brace Jovanovich'),
(14, 'Fight Club', 'W.W. Norton'),
(15, 'Holes', 'Scholastic'),
(16, 'Harry Potter and the Chamber of Secrets', 'Bloomsbury'),
(17, 'Harry Potter and the Prisoner of Azkaban', 'Bloomsbury'),
(18, 'The Fellowship of the Ring', 'George Allen & Unwin'),
(19, 'A Game of Thrones', 'Bantam'),
(20, 'The Lost Tribe', 'Picador USA');

-- insert data into book_authors
insert into tbl_book_authors (book_authors_BookID, book_authors_AuthorName) values
(1, 'Patrick Rothfuss'),
(2, 'Stephen King'),
(3, 'Stephen King'),
(4, 'Frank Herbert'),
(5, 'J.R.R. Tolkien'),
(6, 'Christopher Paolini'),
(6, 'Patrick Rothfuss'),
(8, 'J.K. Rowling'),
(9, 'Haruki Murakami'),
(10, 'Shel Silverstein'),
(11, 'Douglas Adams'),
(12, 'Aldous Huxley'),
(13, 'William Goldman'),
(14, 'Chuck Palahniuk'),
(15, 'Louis Sachar'),
(16, 'J.K. Rowling'),
(17, 'J.K. Rowling'),
(18, 'J.R.R. Tolkien'),
(19, 'George R.R. Martin'),
(20, 'Mark Lee');

-- insert data into library_branch
insert into tbl_library_branch (library_branch_BranchName, library_branch_BranchAddress) values
('Sharpstown', '32 Corner Road'),
('Central', '491 3rd Street'),
('Saline', '40 State Street'),
('Ann Arbor', '101 South University');

-- insert data into book_copies
insert into tbl_book_copies (book_copies_BookID, book_copies_BranchID, book_copies_No_Of_Copies) values
(1, 1, 5),
(2, 1, 5),
(3, 1, 5),
(4, 1, 5),
(5, 1, 5),
(6, 1, 5),
(7, 1, 5),
(8, 1, 5),
(9, 1, 5),
(10, 1, 5),
(11, 1, 5),
(12, 1, 5),
(13, 1, 5),
(14, 1, 5),
(15, 1, 5),
(16, 1, 5),
(17, 1, 5),
(18, 1, 5),
(19, 1, 5),
(20, 1, 5),
(1, 2, 5),
(2, 2, 5),
(3, 2, 5),
(4, 2, 5),
(5, 2, 5),
(6, 2, 5),
(7, 2, 5),
(8, 2, 5),
(9, 2, 5),
(10, 2, 5),
(11, 2, 5),
(12, 2, 5),
(13, 2, 5),
(14, 2, 5),
(15, 2, 5),
(16, 2, 5),
(17, 2, 5),
(18, 2, 5),
(19, 2, 5),
(20, 2, 5),
(1, 3, 5),
(2, 3, 5),
(3, 3, 5),
(4, 3, 5),
(5, 3, 5),
(6, 3, 5),
(7, 3, 5),
(8, 3, 5),
(9, 3, 5),
(10, 3, 5),
(11, 3, 5),
(12, 3, 5),
(13, 3, 5),
(14, 3, 5),
(15, 3, 5),
(16, 3, 5),
(17, 3, 5),
(18, 3, 5),
(19, 3, 5),
(20, 3, 5),
(1, 4, 5),
(2, 4, 5),
(3, 4, 5),
(4, 4, 5),
(5, 4, 5),
(6, 4, 5),
(7, 4, 5),
(8, 4, 5),
(9, 4, 5),
(10, 4, 5),
(11, 4, 5),
(12, 4, 5),
(13, 4, 5),
(14, 4, 5),
(15, 4, 5),
(16, 4, 5),
(17, 4, 5),
(18, 4, 5),
(19, 4, 5),
(20, 4, 5);

-- insert data into borrower
insert into tbl_borrower (borrower_CardNo, borrower_BorrowerName, borrower_BorrowerAddress, borrower_BorrowerPhone) values
(100, 'Joe Smith', '1321 4th Street, New York, NY 10014', '212-312-1234'),
(101, 'Jane Smith', '1321 4th Street, New York, NY 10014', '212-931-4124'),
(102, 'Tom Li', '981 Main Street, Ann Arbor, MI 48104', '734-902-7455'),
(103, 'Angela Thompson', '2212 Green Avenue, Ann Arbor, MI 48104', '313-591-2122'),
(104, 'Harry Emnace', '121 Park Drive, Ann Arbor, MI 48104', '412-512-5522'),
(105, 'Tom Haverford', '23 75th Street, New York, NY 10014', '212-631-3418'),
(106, 'Haley Jackson', '231 52nd Avenue New York, NY 10014', '212-419-9935'),
(107, 'Michael Horford', '653 Glen Avenue, Ann Arbor, MI 48104', '734-998-1513');

-- insert data into book_loans
insert into tbl_book_loans (book_loans_BookID, book_loans_BranchID, book_loans_CardNo, book_loans_DateOut, book_loans_DueDate) values
(1, 1, 100, '2018-01-01', '2018-02-02'),
(2, 1, 100, '2018-01-01', '2018-02-02'),
(3, 1, 100, '2018-01-01', '2018-02-02'),
(4, 1, 100, '2018-01-01', '2018-02-02'),
(5, 1, 102, '2018-01-03', '2018-02-03'),
(6, 1, 102, '2018-01-03', '2018-02-03'),
(7, 1, 102, '2018-01-03', '2018-02-03'),
(8, 1, 102, '2018-01-03', '2018-02-03'),
(9, 1, 102, '2018-01-03', '2018-02-03'),
(11, 1, 102, '2018-01-03', '2018-02-03'),
(12, 2, 105, '2017-12-12', '2018-01-12'),
(10, 2, 105, '2017-12-12', '2017-01-12'),
(20, 2, 105, '2018-02-03', '2018-03-03'),
(18, 2, 105, '2018-01-05', '2018-02-05'),
(19, 2, 105, '2018-01-05', '2018-02-05'),
(19, 2, 100, '2018-01-03', '2018-02-03'),
(11, 2, 106, '2018-01-07', '2018-02-07'),
(1, 2, 106, '2018-01-07', '2018-02-07'),
(2, 2, 100, '2018-01-07', '2018-02-07'),
(3, 2, 100, '2018-01-07', '2018-02-07'),
(5, 2, 105, '2017-12-12', '2018-01-12'),
(4, 3, 103, '2018-01-09', '2018-02-09'),
(7, 3, 102, '2018-01-03', '2018-02-03'),
(17, 3, 102, '2018-01-03', '2018-02-03'),
(16, 3, 104, '2018-01-03', '2018-02-03'),
(15, 3, 104, '2018-01-03', '2018-02-03'),
(15, 3, 107, '2018-01-03', '2018-02-03'),
(14, 3, 104, '2018-01-03', '2018-02-03'),
(13, 3, 107, '2018-01-03', '2018-02-03'),
(13, 3, 102, '2018-01-03', '2018-02-03'),
(19, 3, 102, '2017-12-12', '2018-01-12'),
(20, 4, 103, '2018-01-03', '2018-02-03'),
(1, 4, 102, '2018-01-12', '2018-02-12'),
(3, 4, 107, '2018-01-03', '2018-02-03'),
(18, 4, 107, '2018-01-03', '2018-02-03'),
(12, 4, 102, '2018-01-04', '2018-02-04'),
(11, 4, 103, '2018-01-15', '2018-02-15'),
(9, 4, 103, '2018-01-15', '2018-02-15'),
(7, 4, 107, '2018-01-01', '2018-02-02'),
(4, 4, 103, '2018-01-01', '2018-02-02'),
(1, 4, 103, '2017-02-02', '2018-03-02'),
(20, 4, 103, '2018-01-03', '2018-02-03'),
(1, 4, 102, '2018-01-12', '2018-02-12'),
(3, 4, 107, '2018-01-13', '2018-02-13'),
(18, 4, 107, '2018-01-13', '2018-02-13'),
(12, 4, 102, '2018-01-14', '2018-02-14'),
(11, 4, 103, '2018-01-15', '2018-02-15'),
(9, 4, 103, '2018-01-15', '2018-02-15'),
(7, 4, 107, '2018-01-19', '2018-02-19'),
(4, 4, 103, '2018-01-19', '2018-02-19'),
(1, 4, 103, '2018-01-22', '2018-02-22');

-- task 1: copies of The Lost Tribe at Sharpstown
select b.book_Title, lb.library_branch_BranchName, bc.book_copies_No_Of_Copies
from tbl_book_copies bc
join tbl_book b 
on bc.book_copies_BookID = b.book_BookID
join tbl_library_branch lb 
on bc.book_copies_BranchID = lb.library_branch_BranchID
where b.book_Title = 'The Lost Tribe' and lb.library_branch_BranchName = 'Sharpstown';

-- task 2: copies of The Lost Tribe at each branch
select b.book_Title, lb.library_branch_BranchName, bc.book_copies_No_Of_Copies
from tbl_book_copies bc
join tbl_book b on bc.book_copies_BookID = b.book_BookID
join tbl_library_branch lb on bc.book_copies_BranchID = lb.library_branch_BranchID
where b.book_Title = 'The Lost Tribe';

-- task 3: borrowers with no books checked out
select br.borrower_BorrowerName
from tbl_borrower br
where br.borrower_CardNo not in (select bl.book_loans_CardNo from tbl_book_loans bl);

-- task 4: books due on 2018-02-03 at Sharpstown with borrower name and address
select b.book_Title, br.borrower_BorrowerName, br.borrower_BorrowerAddress
from tbl_book_loans bl
join tbl_book b on bl.book_loans_BookID = b.book_BookID
join tbl_library_branch lb on bl.book_loans_BranchID = lb.library_branch_BranchID
join tbl_borrower br on bl.book_loans_CardNo = br.borrower_CardNo
where lb.library_branch_BranchName = 'Sharpstown' and bl.book_loans_DueDate = '2018-02-03';

-- task 5: total books loaned out from each branch
select lb.library_branch_BranchName, count(bl.book_loans_LoansID) as total_books_loaned
from tbl_library_branch lb
left join tbl_book_loans bl on lb.library_branch_BranchID = bl.book_loans_BranchID
group by lb.library_branch_BranchName
order by total_books_loaned desc;

-- task 6: borrowers with more than five books checked out
select br.borrower_BorrowerName, br.borrower_BorrowerAddress, count(bl.book_loans_LoansID) as books_checked_out
from tbl_borrower br
join tbl_book_loans bl on br.borrower_CardNo = bl.book_loans_CardNo
group by br.borrower_CardNo, br.borrower_BorrowerName, br.borrower_BorrowerAddress
having count(bl.book_loans_LoansID) > 5;

-- task 7: books by Stephen King and copies at Central
select b.book_Title, lb.library_branch_BranchName, bc.book_copies_No_Of_Copies
from tbl_book b
join tbl_book_authors ba on b.book_BookID = ba.book_authors_BookID
join tbl_book_copies bc on b.book_BookID = bc.book_copies_BookID
join tbl_library_branch lb on bc.book_copies_BranchID = lb.library_branch_BranchID
where ba.book_authors_AuthorName = 'Stephen King' and lb.library_branch_BranchName = 'Central';

