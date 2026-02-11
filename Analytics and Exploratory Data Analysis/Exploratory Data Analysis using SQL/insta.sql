create database instagram_data;
create table instagram_data (
post_id varchar(255),
account_id varchar(255),
account_username varchar(255),
account_name varchar(255),
description text,
duration_secs int,
publish_time datetime,
permalink varchar(255),
post_type varchar(255),
data_comment varchar(255),
data varchar(50),
impressions int,
reach int,
likes int,
shares int,
follows int,
comments int,
saves int,
plays int
);
alter table instagram_data
rename column accont_username to account_username;
alter table instagram_data
rename column data to date;
show variables like 'secure_file_priv';
create table instagram_data_2 (
    id INT AUTO_INCREMENT PRIMARY KEY,

    date DATE,
    impressions INT,
    from_home INT,
    from_hashtags INT,
    from_explore INT,
    from_other INT,

    saves INT,
    comments INT,
    shares INT,
    likes INT,
    profile_visits INT,
    follows INT,

    conversion_rate DECIMAL(10,4),

    caption TEXT,
    hashtags TEXT
);
alter table instagram_data_2
modify conversion_rate decimal(12,8);
load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/instagram-data.csv'
into table instagram_data_2
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(date, impressions, from_home, from_hashtags, from_explore,
 from_other, saves, comments, shares, likes, profile_visits,
 follows, @conversion_rate_raw, caption, hashtags)
SET 
    conversion_rate = NULLIF(@conversion_rate_raw, '');