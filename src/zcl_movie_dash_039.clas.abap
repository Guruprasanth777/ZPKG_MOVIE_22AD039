CLASS zcl_movie_dash_039 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_movie_dash_039 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA: lt_movies TYPE TABLE OF zcds_mov_analyt_039.

    SELECT *
      FROM zcds_mov_analyt_039
      INTO TABLE @lt_movies.

    out->write( '--- Movie Analytics ---' ).

    LOOP AT lt_movies INTO DATA(ls_movie).

      out->write(
 |Movie: { ls_movie-title }  Views: { ls_movie-total_views }  Rating: { ls_movie-avg_rating DECIMALS = 1 }|
).

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
