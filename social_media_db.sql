CREATE EXTENSION IF NOT EXISTS pgcrypto;
/*creating tables for users, post, comments, likes*/
CREATE TABLE users(
user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
userName VARCHAR(50) UNIQUE,
email VARCHAR(100) UNIQUE,
full_name VARCHAR(100),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE post(
post_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
user_id UUID,
content TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE comments(
comment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id UUID,
user_id UUID,
comment_text TEXT,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (post_id) REFERENCES post(post_id)
);

CREATE TABLE likes(
like_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
post_id UUID,
user_id UUID,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,


FOREIGN KEY (user_id) REFERENCES users(user_id),
FOREIGN KEY (post_id) REFERENCES post(post_id)
);

--INSETRING data users table
INSERT INTO users(userName, email, full_name)
VALUES
('Jane', 'jane@gmail.com', 'Jane Kamau'),
('Brian', 'brian@gamil.com', 'Brain Karimi'),
('Mary', 'mary@gmail.com', 'Mary Jane'),
('Peter', 'peter@gmail.com', 'Peter Mwangi'),
('Simon', 'simon@gmail.com', 'Simon Bull');

INSERT INTO users(userName, email, full_name)
VALUES
('Lewis', 'lewis@gmail.com', 'Lewis Murimi'),
('Alex', 'alex@gmail.com', 'Alex Mwangi');

INSERT INTO users(userName, email, full_name)
VALUES
('John', 'john@gmail.com', 'Jonh Mwangi'),
('Paul', 'paul@gmail.com', 'Paul Seen'),
('Dan', 'dan@gmail.com', 'Dan Maina');

SELECT * FROM users;

--INSETRING data post table
INSERT INTO post(user_id, content)
VALUES
('50946371-1be1-4603-b2d6-305ffe091634', 'A cute one'),
('96784f46-b38c-42cb-979b-093ca19f3778', 'Very handsome'),
('be740815-7824-43a3-be5e-21962fabb84f', 'It a rainy day'),
('e55e91ee-755a-4598-be86-4f02fc626982', 'Too hot for me!!'),
('2653ab29-e55e-4517-a801-dfc969a46729', 'The sun is out'),
('50946371-1be1-4603-b2d6-305ffe091634', 'Happy evinning'),
('96784f46-b38c-42cb-979b-093ca19f3778', 'Na umeiva!!'),
('be740815-7824-43a3-be5e-21962fabb84f', 'Happy weekends');

INSERT INTO post(user_id, content)
VALUES
('e55e91ee-755a-4598-be86-4f02fc626982', 'I am so excited'),
('71d104ec-b804-4ba7-aa75-821f5ef140d7', 'Happy sunday'),
('0102ceca-27aa-4720-8a53-069d8df4ff65', 'Happy to be here!');

INSERT INTO post(user_id, content)
VALUES
('016d0f3b-8a14-4cb3-91f6-52cae923a7c5', null),
('efa08cde-6f37-4617-b153-3b0c410d858f', null),
('bcf0defa-e17a-452c-84c3-092d54ef9b1f', null);


SELECT * FROM post;

--INSETRING data comments table
INSERT INTO comments(post_id, user_id, comment_text )
VALUES
( '1f5a720d-738d-453f-a1c4-cb116a18cec1','50946371-1be1-4603-b2d6-305ffe091634', 'A cute one'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a','96784f46-b38c-42cb-979b-093ca19f3778',  'Very handsome'),
('4f5dae2d-6fc4-4790-a196-a3ff7bab9278', 'be740815-7824-43a3-be5e-21962fabb84f',  'It a rainy day'),
('cc04e8e7-a254-4138-824f-7187812a5884', 'e55e91ee-755a-4598-be86-4f02fc626982',  'Too hot for me!!'),
('1269bc3b-21c9-4162-992c-f3879eb5cd8d', '2653ab29-e55e-4517-a801-dfc969a46729', 'The sun is out'),
('c26fe998-4821-4217-aa0a-24c3cae58ec6', '50946371-1be1-4603-b2d6-305ffe091634', 'Happy evinning'),
('128a61d8-d8bd-4393-9184-ea7e6bd3103b', '96784f46-b38c-42cb-979b-093ca19f3778', 'Na umeiva!!'),
('415dd150-7061-4f00-a0ee-cf0ad51513b7','be740815-7824-43a3-be5e-21962fabb84f', 'Happy weekends'),
('1f5a720d-738d-453f-a1c4-cb116a18cec1', '50946371-1be1-4603-b2d6-305ffe091634', 'Happy evinning' ),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a', '96784f46-b38c-42cb-979b-093ca19f3778', 'It a rainy day'),
('4f5dae2d-6fc4-4790-a196-a3ff7bab9278', 'be740815-7824-43a3-be5e-21962fabb84f', 'Na umeiva!!');

INSERT INTO comments(post_id, user_id, comment_text )
VALUES
('cba7327e-2163-4b69-a37b-8750bd49f28d', 'e55e91ee-755a-4598-be86-4f02fc626982', null),
('217deec3-3121-46fa-8ebe-f064ad4af527', '71d104ec-b804-4ba7-aa75-821f5ef140d7', null),
('1db8f65b-96de-4567-b39f-f4ffb2ee385c', '0102ceca-27aa-4720-8a53-069d8df4ff65', null);



SELECT * FROM comments;


--INSETRING data likes table
INSERT INTO likes (post_id, user_id )
VALUES 
( '1f5a720d-738d-453f-a1c4-cb116a18cec1','50946371-1be1-4603-b2d6-305ffe091634'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a','96784f46-b38c-42cb-979b-093ca19f3778'),
('4f5dae2d-6fc4-4790-a196-a3ff7bab9278', 'be740815-7824-43a3-be5e-21962fabb84f'),
('cc04e8e7-a254-4138-824f-7187812a5884', 'e55e91ee-755a-4598-be86-4f02fc626982'),
('1269bc3b-21c9-4162-992c-f3879eb5cd8d', '2653ab29-e55e-4517-a801-dfc969a46729'),
('c26fe998-4821-4217-aa0a-24c3cae58ec6', '50946371-1be1-4603-b2d6-305ffe091634'),
('128a61d8-d8bd-4393-9184-ea7e6bd3103b', '96784f46-b38c-42cb-979b-093ca19f3778'),
('415dd150-7061-4f00-a0ee-cf0ad51513b7','be740815-7824-43a3-be5e-21962fabb84f'),
('1f5a720d-738d-453f-a1c4-cb116a18cec1', '50946371-1be1-4603-b2d6-305ffe091634'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a', '96784f46-b38c-42cb-979b-093ca19f3778'),
('4f5dae2d-6fc4-4790-a196-a3ff7bab9278', 'be740815-7824-43a3-be5e-21962fabb84f');
INSERT INTO likes (post_id, user_id )
VALUES 
('cc04e8e7-a254-4138-824f-7187812a5884', 'e55e91ee-755a-4598-be86-4f02fc626982'),
('c26fe998-4821-4217-aa0a-24c3cae58ec6', '50946371-1be1-4603-b2d6-305ffe091634'),
('c26fe998-4821-4217-aa0a-24c3cae58ec6', '50946371-1be1-4603-b2d6-305ffe091634'),
('415dd150-7061-4f00-a0ee-cf0ad51513b7','be740815-7824-43a3-be5e-21962fabb84f'),
('415dd150-7061-4f00-a0ee-cf0ad51513b7','be740815-7824-43a3-be5e-21962fabb84f'),
('1f5a720d-738d-453f-a1c4-cb116a18cec1', '50946371-1be1-4603-b2d6-305ffe091634'),
('1f5a720d-738d-453f-a1c4-cb116a18cec1', '50946371-1be1-4603-b2d6-305ffe091634'),
( '1f5a720d-738d-453f-a1c4-cb116a18cec1','50946371-1be1-4603-b2d6-305ffe091634'),
( '1f5a720d-738d-453f-a1c4-cb116a18cec1','50946371-1be1-4603-b2d6-305ffe091634'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a', '96784f46-b38c-42cb-979b-093ca19f3778'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a', '96784f46-b38c-42cb-979b-093ca19f3778'),
('e09c0ea2-2cb2-415c-b584-cfb7253ab01a', '96784f46-b38c-42cb-979b-093ca19f3778');

SELECT * FROM likes;

SELECT * FROM post WHERE user_id = '96784f46-b38c-42cb-979b-093ca19f3778';

SELECT * FROM users WHERE userName LIKE 'P%';

SELECT * FROM POST WHERE created_at > '2026-11-27 11:56:31.947112';

SELECT  * FROM POST ORDER BY created_at DESC;

SELECT count(*) as registred_users from users;

SELECT count(*) as toatalPost from post;

SELECT count(*) as toatalComments from comments;


/*Joining users and post tables*/
SELECT p.post_id, p.user_id, p.content, u.userName, u.email As user_email, u.full_name
FROM post p
JOIN users u ON u.user_id = p.user_id;


/*joining users and the comment tables*/
SELECT c.comment_id, c.comment_text, c.user_id, c.created_at, u.userName, u.email As user_email, u.full_name
FROM comments c
JOIN users u ON u.user_id = c.user_id;


/*joining comments and post tables*/
SELECT c.comment_id, c.comment_text, c.post_id, c.created_at, p.post_id, p.content AS post_content
FROM comments c
JOIN post p ON c.post_id = p.post_id;

/*diplaying all post with their comments, including the ones that have no comments*/
SELECT p.post_id,  p.content AS post_content, c.comment_id,  c.comment_text, c.post_id, c.created_at
FROM comments c
JOIN post p ON c.post_id = p.post_id;


/*diplaying each post alongside the number of like thier have revieced*/
SELECT p.post_id,  p.content AS post_content, l.like_id, l.post_id, l.created_at
FROM  post p
JOIN likes l ON l.post_id = p.post_id;

/*diplaying username alongside post their have created*/
SELECT u.user_id, p.post_id, u.userName,p.content AS post_content, u.email As user_email, u.full_name
FROM users u
JOIN post p 
ON p.user_id = u.user_id;

/*UPDATING A USER FULL NAME USING THE ID*/
UPDATE users 
 SET full_name = 'Jane Eunice' WHERE user_id = '50946371-1be1-4603-b2d6-305ffe091634';

SELECT * FROM users;

/*changing a content of an existing post*/
UPDATE post 
SET content = 'Happy to have you here!' WHERE post_id = '1f5a720d-738d-453f-a1c4-cb116a18cec1';

SELECT content FROM post WHERE post_id = '1f5a720d-738d-453f-a1c4-cb116a18cec1';

/*deleting a comment using its comment id*/
DELETE FROM comments WHERE comment_id = 'b290145e-e6cd-41c0-b6d8-dfdbfb1b1239';
SELECT comment_text FROM comments	WHERE comment_id = 'b290145e-e6cd-41c0-b6d8-dfdbfb1b1239';

/*deleting a post using a post id*/
DELETE FROM post WHERE post_id = 'b290145e-e6cd-41c0-b6d8-dfdbfb1b1239';
SELECT content FROM post WHERE post_id = 'b290145e-e6cd-41c0-b6d8-dfdbfb1b1239';

/*adding column bio to the users table*/
ALTER TABLE users 
ADD COLUMN bio text;
SELECT * FROM users;


/*adding column profiile_picture to the users table*/
ALTER TABLE users 
ADD COLUMN profiile_picture varchar(250);
SELECT * FROM users;

/*changing max length of the username column to 100 characters*/
ALTER TABLE users 
ALTER COLUMN username TYPE varchar(100);
SELECT * FROM users;

/*creating an index on the post table using user_id column*/
CREATE INDEX user_index
ON post (user_id);

SELECT * FROM post where user_id = 1;


/*diplaying the username of each user and the total number of posts they have created. Include users who have not created any posts.*/
SELECT u.user_id, p.post_id, u.userName,p.content AS post_content, u.email As user_email, u.full_name
FROM users u
JOIN post p 
ON p.user_id = u.user_id;




/*Displaying the five most liked posts, showing the post content, author's username and number of likes.*/
SELECT
    p.post_id,
    p.content AS post_content,
    u.userName AS author_username,
    COUNT(l.like_id) AS total_likes
FROM post p
JOIN users u
    ON p.user_id = u.user_id
LEFT JOIN likes l
    ON p.post_id = l.post_id
GROUP BY
    p.post_id,
    p.content,
    u.userName
ORDER BY total_likes DESC
LIMIT 5;


/*Finding users who have never created a post.*/
SELECT u.user_id, p.post_id, u.userName,p.content AS post_content, u.email As user_email, u.full_name 
FROM users u
JOIN post p 
ON p.user_id = u.user_id
WHERE content is null;



/*Displaying the username, post content and comment text for all posts that have received comments*/
SELECT p.post_id, p.user_id, p.content, u.userName, u.email As user_email, u.full_name, c.comment_id, 
c.comment_text, c.post_id, c.created_at
FROM post p
JOIN users u ON u.user_id = p.user_id
JOIN comments c ON c.post_id = p.post_id
WHERE comment_text is not null;


