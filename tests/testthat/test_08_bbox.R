request_url <- function(expr) {
  tryCatch(
    httptest2::without_internet(expr),
    error = function(e) conditionMessage(e)
  )
}

test_that("a numeric bbox is sent like the character form", {
  chr <- request_url(
    fmi_api(request = "getFeature",
            storedquery_id = "fmi::observations::weather::daily::simple",
            starttime = "2024-01-01", endtime = "2024-01-02",
            bbox = "24.5,60.1,25.3,60.4")
  )
  num <- request_url(
    fmi_api(request = "getFeature",
            storedquery_id = "fmi::observations::weather::daily::simple",
            starttime = "2024-01-01", endtime = "2024-01-02",
            bbox = c(24.5, 60.1, 25.3, 60.4))
  )
  expect_match(chr, "GET http://opendata.fmi.fi/wfs", fixed = TRUE)
  expect_identical(num, chr)
})

test_that("obs_weather_daily() accepts the documented numeric bbox", {
  chr <- request_url(
    obs_weather_daily(starttime = "2024-01-01", endtime = "2024-01-02",
                      bbox = "22,64,24,68", cache = FALSE)
  )
  num <- request_url(
    obs_weather_daily(starttime = "2024-01-01", endtime = "2024-01-02",
                      bbox = c(22, 64, 24, 68), cache = FALSE)
  )
  expect_match(chr, "GET http://opendata.fmi.fi/wfs", fixed = TRUE)
  expect_identical(num, chr)
})

test_that("an integer bbox is validated like a double one", {
  expect_true(valid_bbox(c(22L, 64L, 24L, 68L)))
  expect_false(valid_bbox(c(1L, 1L, 1L, 1L)))
})
