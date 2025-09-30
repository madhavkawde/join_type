create table matches (
    id serial primary key,
    home_team varchar(100) not null,
    away_team varchar(100) not null,
    match_date date not null,
    home_score int default 0,
    away_score int default 0,
    status varchar(20) default 'scheduled'
);

select * from matches

create table players (
    id serial primary key,
    player_id int,
    name varchar(100) not null,
    team varchar(100) not null,
    position varchar(50),
   Foreign Key (player_id) REFERENCES matches(id)
);

select * from players

INSERT into matches (id, home_team, away_team, match_date, home_score, away_score, status) values
(1, 'Team A', 'Team B', '2024-07-01', 2, 1, 'completed'),
(2, 'Team C', 'Team D', '2024-07-02', 0, 0, 'scheduled'),
(3, 'Team E', 'Team F', '2024-07-03', 3, 2, 'completed'),
(4, 'Team G', 'Team H', '2024-07-04', 1, 1, 'scheduled'),
(5, 'Team I', 'Team J', '2024-07-05', 4, 0, 'completed'),
(6, 'Team K', 'Team L', '2024-07-06', 2, 2, 'scheduled'),
(7, 'Team M', 'Team N', '2024-07-07', 1, 3, 'completed'),
(8, 'Team O', 'Team P', '2024-07-08', 0, 1, 'scheduled'),
(9, 'Team Q', 'Team R', '2024-07-09', 2, 0, 'completed'),
(10, 'Team S', 'Team T', '2024-07-10', 3, 3, 'scheduled');  


insert into players (id, player_id, name, team, position) values
(1, 1, 'Player 1', 'Team A', 'Forward'),
(2, 1, 'Player 2', 'Team A', 'Midfielder'),
(3, 1, 'Player 3', 'Team A', 'Defender'),
(4, 1, 'Player 4', 'Team A', 'Goalkeeper'),
(5, 2, 'Player 5', 'Team B', 'Forward'),
(6, 2, 'Player 6', 'Team B', 'Midfielder'),
(7, 2, 'Player 7', 'Team B', 'Defender'),
(8, 2, 'Player 8', 'Team B', 'Goalkeeper'),
(9, 3, 'Player 9', 'Team C', 'Forward'),
(10, 3, 'Player 10', 'Team C', 'Midfielder'),
(11, 3, 'Player 11', 'Team C', 'Defender'),
(12, 3, 'Player 12', 'Team C', 'Goalkeeper'),
(13, 4, 'Player 13', 'Team D', 'Forward'),
(14, 4, 'Player 14', 'Team D', 'Midfielder'),
(15, 4, 'Player 15', 'Team D', 'Defender'),
(16, 4, 'Player 16', 'Team D', 'Goalkeeper'),
(17, 5, 'Player 17', 'Team E', 'Forward'),
(18, 5, 'Player 18', 'Team E', 'Midfielder'),
(19, 5, 'Player 19', 'Team E', 'Defender'),
(20, 5, 'Player 20', 'Team E', 'Goalkeeper');

select * from matches as m
left join players as p
on m.id = p.player_id

