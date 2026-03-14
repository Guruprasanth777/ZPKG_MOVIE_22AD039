CLASS zcl_movie_data_22ad039 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_movie_data_22ad039 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    "Movie table structure
    DATA: ls_movie TYPE zmovie_22ad039.

    ls_movie-client = '100'.
    ls_movie-movie_id = 1.
    ls_movie-title = 'Avengers'.
    ls_movie-genre = 'Action'.
    ls_movie-rating = '4.7'.
    INSERT zmovie_22ad039 FROM @ls_movie.

    ls_movie-movie_id = 2.
    ls_movie-title = 'Interstellar'.
    ls_movie-genre = 'Sci-Fi'.
    ls_movie-rating = '4.8'.
    INSERT zmovie_22ad039 FROM @ls_movie.

    ls_movie-movie_id = 3.
    ls_movie-title = 'Inception'.
    ls_movie-genre = 'Sci-Fi'.
    ls_movie-rating = '4.6'.
    INSERT zmovie_22ad039 FROM @ls_movie.

    out->write( 'Movie data inserted successfully' ).

DATA: ls_watch TYPE zth_hsty_22ad039.

ls_watch-client = '100'.
ls_watch-watch_id = 1.
ls_watch-user_id = 101.
ls_watch-movie_id = 1.
ls_watch-watch_date = sy-datum.
INSERT zth_hsty_22ad039 FROM @ls_watch.

ls_watch-watch_id = 2.
ls_watch-user_id = 102.
ls_watch-movie_id = 1.
ls_watch-watch_date = sy-datum.
INSERT zth_hsty_22ad039 FROM @ls_watch.

ls_watch-watch_id = 3.
ls_watch-user_id = 103.
ls_watch-movie_id = 2.
ls_watch-watch_date = sy-datum.
INSERT zth_hsty_22ad039 FROM @ls_watch.

ls_watch-watch_id = 4.
ls_watch-user_id = 104.
ls_watch-movie_id = 3.
ls_watch-watch_date = sy-datum.
INSERT zth_hsty_22ad039 FROM @ls_watch.
  ENDMETHOD.

ENDCLASS.
