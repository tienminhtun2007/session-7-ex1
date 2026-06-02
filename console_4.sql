create table book (
                      book_id serial primary key,
                      title varchar(255),
                      author varchar(100),
                      genre varchar(50),
                      price decimal(10,2),
                      description text,
                      created_at timestamp default current_timestamp
);
EXPLAIN ANALYSE select *
        from book
        where author ilike '%Rowling%';

CREATE INDEX idx_book_author ON book(author);

insert into book(title, author, genre, price, description)
select
    'Book ' || i,
    case
        when i % 100 = 0 then 'J.K. Rowling'
        else 'Author ' || i
        end,
    'Fiction',
    100000 + i,
    'Demo data'
from generate_series(1, 10000) as i;

create extension if not exists pg_trgm;

create index idx_book_author_trgm
    on book
        using gin (author gin_trgm_ops);

CREATE INDEX idx_book_genre ON book(genre);
EXPLAIN
select *
from book
where genre = 'Fantasy';

create index idx_book_title_trgm
    on book
        using gin (title gin_trgm_ops);

EXPLAIN
select *
from book
where title ilike '%aby%';

CLUSTER book USING idx_book_genre;

