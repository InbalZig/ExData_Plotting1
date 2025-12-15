# plot2.R

file_path <- "household_power_consumption.txt"

dat <- read.table(
  file_path,
  header = TRUE,
  sep = ";",
  stringsAsFactors = FALSE,
  na.strings = "?"
)

dat$Date <- as.Date(dat$Date, format = "%d/%m/%Y")
dat2 <- dat[dat$Date %in% as.Date(c("2007-02-01", "2007-02-02")), ]

dt <- as.POSIXct(paste(dat2$Date, dat2$Time), format = "%Y-%m-%d %H:%M:%S")
gap <- as.numeric(dat2$Global_active_power)

png("plot2.png", width = 480, height = 480)
plot(dt, gap,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)")
dev.off()
