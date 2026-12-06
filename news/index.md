# Changelog

## waterconsumersurvey 2.0.0

### Data protection

This version reduces the data so that they no longer point to single
households.

- Removed the household coordinates (`latitude`, `longitude`) and
  `gps_method`.
- Removed the place names below the district (`traditional_authority`,
  `group_village_headman`, `village`). `district` stays.
- Removed the household characteristics `attended_school`,
  `highest_education_qualification`, `marital_status`, `religion`,
  `monthly_family_income` and `household_size`.
- Removed `household_id`. It was a household number within a village and
  not a unique key of the rows.
- The data now have 423 rows and 28 variables (before: 41 variables). No
  row was removed and no remaining value was changed.
- The raw file in `data-raw/` is the reduced one. The reduction is also
  written down in `data-raw/data_processing.R`.

### Other changes

- The version number follows the releases again: `DESCRIPTION` still
  said 0.0.0.9000 at the time of release 1.0.0.
- `.Rhistory` is no longer tracked.

## waterconsumersurvey 1.0.0

- First release.
