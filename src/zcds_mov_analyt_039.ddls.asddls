@AbapCatalog.sqlViewName: 'ZMVAN039'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Movie Analytics View'

define view ZCDS_MOV_ANALYT_039
  as select from zth_hsty_22ad039 as watch
  inner join zmovie_22ad039 as movie
    on watch.movie_id = movie.movie_id
{

  key movie.movie_id,
      movie.title,
      movie.genre,

      count(*) as total_views,
      avg(movie.rating) as avg_rating

}
group by
  movie.movie_id,
  movie.title,
  movie.genre
