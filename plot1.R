# plot1.R

# 1) Read data (expects household_power_consumption.txt in repo root)
file_path <- "household_power_consumption.txt"

dat <- read.table(
  file_path,
  header = TRUE,
  sep = ";",
  stringsAsFactors = FALSE,
  na.strings = "?"
)

# 2) Subset to 2007-02-01 and 2007-02-02
dat$Date <- as.Date(dat$Date, format = "%d/%m/%Y")
dat2 <- dat[dat$Date %in% as.Date(c("2007-02-01", "2007-02-02")), ]

# 3) Make Plot 1 and save to PNG (480x480)
png("plot1.png", width = 480, height = 480)

hist(as.numeric(dat2$Global_active_power),
     col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")

dev.off()
