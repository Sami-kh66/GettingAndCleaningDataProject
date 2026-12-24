# Course Project - Getting and Cleaning Data
# Sami Khaled Qasem

# extract zip if folder is not there
if (!file.exists("UCI HAR Dataset")) {
  unzip("UCI_HAR_Dataset.zip")
}

# read features and activity labels
features <- read.table("UCI HAR Dataset/features.txt", stringsAsFactors = FALSE)
act_labels <- read.table("UCI HAR Dataset/activity_labels.txt", stringsAsFactors = FALSE)

# read training data
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
sub_train <- read.table("UCI HAR Dataset/train/subject_train.txt")

# read test data
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
sub_test <- read.table("UCI HAR Dataset/test/subject_test.txt")

# 1. merge train and test
x_all <- rbind(x_train, x_test)
y_all <- rbind(y_train, y_test)
sub_all <- rbind(sub_train, sub_test)

# add names
colnames(x_all) <- features[, 2]
colnames(y_all) <- "activityId"
colnames(sub_all) <- "subject"

full_data <- cbind(sub_all, y_all, x_all)

# 2. get only mean and std columns
idx <- grep("mean\\(\\)|std\\(\\)", features[, 2])
keep <- c(1, 2, idx + 2)
sub_data <- full_data[, keep]

# 3. put activity names
sub_data$activityId <- factor(sub_data$activityId,
                              levels = act_labels[, 1],
                              labels = act_labels[, 2)
names(sub_data)[2] <- "activity"

# 4. clean variable names
nm <- features[, 2][idx]
nm <- gsub("\\(\\)", "", nm)
nm <- gsub("-", "", nm)
nm <- gsub("^t", "time", nm)
nm <- gsub("^f", "frequency", nm)
nm <- gsub("Acc", "Accelerometer", nm)
nm <- gsub("Gyro", "Gyroscope", nm)
nm <- gsub("Mag", "Magnitude", nm)
nm <- gsub("BodyBody", "Body", nm)
nm <- gsub("mean", "Mean", nm)
nm <- gsub("std", "Std", nm)

names(sub_data) <- c("subject", "activity", nm)

# 5. average by subject and activity
tidy <- aggregate(. ~ subject + activity, data = sub_data, FUN = mean)

# sort rows
tidy <- tidy[order(tidy$subject, tidy$activity), ]
rownames(tidy) <- NULL

# save
write.table(tidy, file = "tidy_data.txt", row.names = FALSE)