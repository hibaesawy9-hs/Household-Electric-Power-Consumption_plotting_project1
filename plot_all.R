
# PROJECT: Household Electric Power Consumption

# 1. LOAD AND FILTER DATA

txtFile <- "household_power_consumption.txt"

# Read the full dataset (handle '?' as NA)
fullData <- read.table(txtFile, header = TRUE, sep = ";", na.strings = "?", stringsAsFactors = FALSE)

# Subset data for 2007-02-01 and 2007-02-02
data <- fullData[fullData$Date %in% c("1/2/2007", "2/2/2007"), ]


rm(fullData)

# 2. CONVERT DATE AND TIME

# Create a new DateTime column by combining Date and Time strings
data$DateTime <- as.POSIXct(paste(data$Date, data$Time), format = "%d/%m/%Y %H:%M:%S")

# 3. GENERATE PLOTS


# PLOT 1: Histogram of Global Active Power
png("plot1.png", width = 480, height = 480)
hist(data$Global_active_power, 
     col = "red", 
     main = "Global Active Power", 
     xlab = "Global Active Power (kilowatts)")
dev.off()

# PLOT 2: Time Series of Global Active Power
png("plot2.png", width = 480, height = 480)
plot(data$DateTime, data$Global_active_power, 
     type = "l", 
     xlab = "", 
     ylab = "Global Active Power (kilowatts)")
dev.off()

# PLOT 3: Energy Sub-metering
png("plot3.png", width = 480, height = 480)
plot(data$DateTime, data$Sub_metering_1, type = "l", col = "black", xlab = "", ylab = "Energy sub metering")
lines(data$DateTime, data$Sub_metering_2, type = "l", col = "red")
lines(data$DateTime, data$Sub_metering_3, type = "l", col = "blue")
legend("topright", 
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"), 
       col = c("black", "red", "blue"), 
       lty = 1)
dev.off()

# PLOT 4: Multi-plot Dashboard (2x2)
png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2)) # Create a 2x2 grid

# Top-Left: Global Active Power
plot(data$DateTime, data$Global_active_power, type = "l", xlab = "", ylab = "Global Active Power")

# Top-Right: Voltage
plot(data$DateTime, data$Voltage, type = "l", xlab = "datetime", ylab = "Voltage")

# Bottom-Left: Sub-metering
plot(data$DateTime, data$Sub_metering_1, type = "l", col = "black", xlab = "", ylab = "Energy sub metering")
lines(data$DateTime, data$Sub_metering_2, col = "red")
lines(data$DateTime, data$Sub_metering_3, col = "blue")
legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"), 
       col = c("black", "red", "blue"), lty = 1, bty = "n")

# Bottom-Right: Global Reactive Power
plot(data$DateTime, data$Global_reactive_power, type = "l", xlab = "datetime", ylab = "Global_reactive_power")

dev.off()

