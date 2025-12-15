# plot4.R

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
vol <- as.numeric(dat2$Voltage)
grp <- as.numeric(dat2$Global_reactive_power)
s1  <- as.numeric(dat2$Sub_metering_1)
s2  <- as.numeric(dat2$Sub_metering_2)
s3  <- as.numeric(dat2$Sub_metering_3)

png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2), mar = c(4, 4, 2, 1))

# Top-left
plot(dt, gap, type = "l", xlab = "", ylab = "Global Active Power")

# Top-right
plot(dt, vol, type = "l", xlab = "datetime", ylab = "Voltage")

# Bottom-left
plot(dt, s1, type = "l", xlab = "", ylab = "Energy sub metering")
lines(dt, s2, col = "red")
lines(dt, s3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"),
       lty = 1,
       bty = "n")

# Bottom-right
plot(dt, grp, type = "l", xlab = "datetime", ylab = "Global_reactive_power")

dev.off()
