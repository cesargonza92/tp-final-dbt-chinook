
  
  create view "airbyte_pfinal2"."analytics"."stg_track__dbt_tmp" as (
    

select
  TrackId     as track_id,
  Name        as track_name,
  AlbumId     as album_id,
  GenreId     as genre_id,
  MediaTypeId as media_type_id,
  Milliseconds as milliseconds,
  UnitPrice   as track_unit_price
from "airbyte_pfinal2"."main"."Track"
  );
