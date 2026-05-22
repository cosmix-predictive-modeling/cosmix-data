# Cases

Case-level records extracted from the PERPEST (extended) database.

## Usage

``` r
cosmix_cases
```

## Format

### `cosmix_cases`

The cardinality of the data is one row per case, where a case is defined
by the combination of pesticide, test conditions, endpoint, and effect
type. For example, a study testing two concentrations of one pesticide
on two endpoints and reporting both direct and indirect effects
contributes 2 x 2 x 2 = 8 cases. The dataset features the following
columns:

- endpoint:

  Ecological endpoint.

- effect_class_raw:

  Original effect class value from the source data.

- effect_class:

  Recoded effect class: 0 = no effect, 1 = slight effects, 2 = clear
  effects.

- effect_type:

  Type of effect, e.g. direct or indirect.

- pesticide:

  Pesticide name, in lower case.

- pesticide_type:

  Pesticide type, in lower case.

- concentration_ug_L:

  Pesticide concentration, in micrograms per litre.

- hydrology:

  Hydrological regime.

- exposition_type:

  Exposure type.

- temperature:

  Temperature.

- casrn:

  CAS Registry Number.

- climate:

  Climate classification.

- season:

  Season.

- comm_noec:

  Community-level NOEC-like concentration field from the source data.

- applications:

  Number or description of pesticide applications.

- has_macrophytes:

  Whether macrophytes were present.

- replicates:

  Number of replicates.

- pretreatment_period_day:

  Pretreatment period, in days.

- volume_L:

  Experimental system volume, in litres.

- water_type:

  Water type.

- sediment_type:

  Sediment type.

- nutrient_add:

  Nutrient addition.

- location:

  Study location.

- cosm_type:

  Type of cosm experiment.

- duration_day:

  Experiment duration, in days.

- duration_perpest:

  PERPEST duration category or field.

- analysis_method_comm:

  Community-level analysis method.

- analysis_method_pop:

  Population-level analysis method.

- dataset:

  Source database.

- case_id:

  Case identifier.

- reference_id:

  Reference identifier.

- reference:

  Bibliographic reference.

## Source

PERPEST database, May 2026 version.

## Details

Cases originating from the same study may be statistically dependent.
The dataset treats them as separate observations.
