# COSMIX modelling dataset

Clean modelling dataset joining case-level observations with
pesticide-level metadata and physicochemical properties.

## Usage

``` r
cosmix_dataset
```

## Format

### `cosmix_dataset`

The cardinality of the data is one row per modelling case, where a case
is defined by the combination of pesticide, test conditions, endpoint,
and effect type. The dataset features the following columns:

- y_effect_class:

  Response variable: 0 = no effect, 1 = slight effects, 2 = clear
  effects.

- x_effect_type:

  Effect type.

- x_pesticide:

  Pesticide name.

- x_pesticide_type:

  Pesticide type.

- x_tmoa:

  Toxic mode of action.

- x_molecule_group:

  Chemical molecule group.

- x_dt50:

  Degradation half-life.

- x_hc50:

  Hazardous concentration affecting 50% of species.

- x_henry:

  Henry's law constant.

- x_koc:

  Organic carbon-water partition coefficient.

- x_concentration_ug_L:

  Exposure concentration, in micrograms per litre.

- x_hydrology:

  Hydrological regime.

- x_exposition_type:

  Exposure type.

- x_temperature:

  Temperature.

- x_endpoint:

  Ecological endpoint.

## Source

PERPEST database, May 2026 version.
