# Code Book

## Data source

The original data comes from the UCI Machine Learning Repository:
Human Activity Recognition Using Smartphones Dataset (Version 1.0).

It contains accelerometer and gyroscope readings from Samsung Galaxy S smartphones
worn by 30 volunteers while doing 6 different activities.

## Files used from original data

- `features.txt` : names of the 561 measurement variables
- `activity_labels.txt` : names of the 6 activities
- `train/X_train.txt`, `train/y_train.txt`, `train/subject_train.txt`
- `test/X_test.txt`, `test/y_test.txt`, `test/subject_test.txt`

## Transformations made

1. Merged train and test sets with `rbind` and `cbind` into one data frame.
2. Kept only columns with `mean()` or `std()` in their name (66 columns). Other columns were removed.
3. Replaced activity numbers (1-6) with descriptive activity labels:
   - WALKING
   - WALKING_UPSTAIRS
   - WALKING_DOWNSTAIRS
   - SITTING
   - STANDING
   - LAYING
4. Renamed variables to be more readable:
   - prefix `t` changed to `Time`
   - prefix `f` changed to `Frequency`
   - `Acc` changed to `Accelerometer`
   - `Gyro` changed to `Gyroscope`
   - `Mag` changed to `Magnitude`
   - `mean()` changed to `Mean` and `std()` changed to `Std`
   - dashes and parentheses removed
5. Calculated the average of each variable for every subject and every activity using `aggregate()`, and saved the result as `tidy_data.txt`.

## Variables in `tidy_data.txt`

- `subject` : integer from 1 to 30, identifies the volunteer
- `activity` : character/factor, activity name (6 possible values)
- remaining 66 columns : averages of mean and std measurements for that subject and activity

The 66 measurement columns follow this naming pattern:
- `Time...` : time domain signals
- `Frequency...` : frequency domain signals
- `...Accelerometer...` : accelerometer measurements
- `...Gyroscope...` : gyroscope measurements
- `...Magnitude...` : magnitude of signal
- `...Mean` or `...Std` : mean or standard deviation
- `...X`, `...Y`, `...Z` : axis direction (if applicable)