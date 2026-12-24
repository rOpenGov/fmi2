httptest2::with_mock_api({

  test_that("days without precipitation are returned as 0 mm, not -1", {
    # Turku Artukainen, 2019-01-01 to 2019-01-05. The recorded FMI response
    # holds rrday = 4.0, -1.0, 3.9, -1.0, -1.0, where -1 means that it did
    # not rain at all.
    turku_id <- 100949
    obs_dat <- get_precipitation(interval = "daily", starttime = "2019-01-01",
                                 endtime = "2019-01-05",
                                 fmisid = turku_id, cache = FALSE)
    obs_dat <- obs_dat[order(obs_dat$time), ]

    expect_equal(obs_dat$value, c(4.0, 0, 3.9, 0, 0))
    expect_false(any(obs_dat$value < 0, na.rm = TRUE))
    expect_equal(sum(obs_dat$value), 7.9)
  })
})
