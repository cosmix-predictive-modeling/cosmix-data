# Changelog

## cosmix.data (development version)

- Fixed missing endpoint group for new “Oxygen”, “pH” and “Nutrients”
  endpoints.
- Reorder columns in data

## cosmix.data 0.5.0

- Updated dataset with Community endpoint split into Oxygen, pH and
  Nutrients.
- SSDs parameters are now computed using the “fungicide” protocol
  always, irrespective of the actual pesticide type.
- SSDs parameters are reported as individual columns in the dataset.

## cosmix.data 0.4.0

- Column renames:
  - `dt50` becomes `pesticide_dt50`
  - `henry` becomes `pesticide_henry`
  - `koc` becomes `pesticide_koc`
  - `log_kow` becomes `pesticide_log_kow`
  - `sediment_type` becomes `sediment`
  - `applications` becomes `n_applications`
- Dataset columns are now alphabetically sorted.

## cosmix.data 0.3.1

- Update data with revised dataset version
  `"New PERPEST database 16072026_EN_AR_rev"`.
- Added new columns `pesticide_tmoa_group` and `endpoint_group`.

## cosmix.data 0.3.0

- Update SSD data with with `{ssdbuilder}` v0.4.0.
- Update SSD data with dataset version
  `"New PERPEST database 16072026_EN_AR"`.

## cosmix.data 0.2.2

- Corrected column types in dataset.

## cosmix.data 0.2.1

- Update SSD data with with `{ssdbuilder}` v0.3.5.

## cosmix.data 0.2.0

- SSD data updated with `{ssdbuilder}` v0.3.4.

## cosmix.data 0.1.0

- Initial release.
