httptest2::with_mock_api({

  test_that("add_station() works when crs is NULL", {
    # Use Hanko Tulliniemi weather station
    hanko_id <- 100946
    obs_dat <- obs_weather_daily(starttime = "2019-01-01",
                                 endtime = "2019-01-04",
                                 fmisid = hanko_id)
    res <- add_station(obs_dat, crs = NULL)
    expect_true(all(as.character(res$fmisid) == as.character(hanko_id)))
    expect_equal(sf::st_crs(res), sf::st_crs(obs_dat))
  })

  test_that("station = TRUE works in the get_*() wrappers with the default crs", {
    hanko_id <- 100946
    obs_dat <- obs_weather_daily(starttime = "2019-01-01",
                                 endtime = "2019-01-04",
                                 fmisid = hanko_id)
    local_mocked_bindings(obs_weather_daily = function(...) obs_dat,
                          .package = "fmi2")
    res <- get_precipitation(interval = "daily", fmisid = hanko_id,
                             starttime = "2019-01-01", endtime = "2019-01-04",
                             station = TRUE, cache = FALSE)
    expect_true("station_name" %in% names(res))
    expect_true(all(as.character(res$fmisid) == as.character(hanko_id)))
  })
})
