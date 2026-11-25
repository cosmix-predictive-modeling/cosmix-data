# Cases

Case-level records of micro- and mesocosm experiments, compiled for the
publication "Predicting pesticide effects on freshwater ecosystems using
machine learning and micro- and mesocosm data" (Gherardi et al.).

## Usage

``` r
cosmix_cases
```

## Format

### `cosmix_cases`

A data frame with one row per case-endpoint combination with a reported
effect class.

The dataset features the following columns:

- case_id:

  Case identifier from the source database.

- climate:

  Climate classification.

- concentration_ug_L:

  Pesticide concentration, in micrograms per litre.

- cosm_type:

  Type of cosm experiment.

- dt50:

  Water degradation half-life, in days, using experimental values when
  available and FOOTPRINT values otherwise.

- duration_day:

  Experiment duration, in days.

- duration_perpest:

  PERPEST exposure duration field or category.

- effect_class:

  Recoded effect class: 0 = no effect, 1 = slight effects, 2 = clear
  effects.

- effect_class_raw:

  Original effect class value from the source data, an integer from -5
  to 5. The absolute value is the PERPEST effect class (1 to 5, see
  Details); the sign distinguishes the original endpoint-specific source
  columns from which the value was extracted.

- effect_type:

  Type of effect: `direct` or `indirect`.

- endpoint:

  Ecological endpoint, derived from the original endpoint-specific
  columns.

- endpoint_group:

  Endpoint grouped into broader taxonomic/functional categories.

- exposure_type:

  Exposure type.

- hc50_acute:

  Acute HC50 value, in micrograms per litre.

- hc50_chronic:

  Chronic HC50 value, in micrograms per litre.

- hc50_perpest:

  PERPEST HC50 value, in micrograms per litre.

- has_macrophytes:

  Whether macrophytes were present.

- hydrology:

  Hydrological regime.

- indoor_outdoor:

  Whether the experiment was conducted indoors or outdoors.

- mu_log10_mg_L_acute:

  Acute SSD median, in log10 base, with micrograms per litre as
  underlying unit.

- mu_log10_mg_L_chronic:

  Chronic SSD median, in log10 base, with micrograms per litre as
  underlying unit.

- n_applications:

  Number of pesticide applications.

- nutrient_add:

  Whether nutrients were added.

- pesticide:

  Pesticide name, in lower case.

- pesticide_cas:

  CAS Registry Number.

- pesticide_henry:

  Henry's law coefficient at 25 degrees C, in Pa m3 mol-1.

- pesticide_koc:

  Organic carbon-water partition coefficient, in L kg-1.

- pesticide_log_kow:

  Octanol-water partition coefficient, expressed as log Kow.

- pesticide_molecule_group:

  Pesticide molecule group.

- pesticide_tmoa:

  Pesticide toxic mode of action.

- pesticide_tmoa_group:

  Pesticide toxic mode of action, grouped into broader toxicological
  categories.

- pesticide_type:

  Pesticide type.

- reference_id:

  Reference identifier.

- sd_log10_acute:

  Acute SSD standard deviation, in log10 base.

- sd_log10_chronic:

  Chronic SSD standard deviation, in log10 base.

- sediment:

  Whether sediment was present.

- temperature:

  Temperature.

- volume_L:

  Experimental system volume, in litres.

## Source

Dataset compiled for the publication "Predicting pesticide effects on
freshwater ecosystems using machine learning and micro- and mesocosm
data" (Gherardi et al.).

## Details

Cases originating from the same study may be statistically dependent.
The dataset treats them as separate observations.

The source data classifies the effect demonstrated in each case on an
ordinal scale from 1 to 5:

1.  No effects demonstrated.

2.  Confined effect on individual sampling date directly after
    treatment.

3.  Clear short-term effects on a sequence of sampling dates, recovery
    within 8 weeks after last application.

4.  Clear effects (abundance reduction, sensible species elimination),
    complete recovery not demonstrated within 8 weeks after last
    treatment due to study duration shortness.

5.  Clear long-term effects (sensible species elimination, effects on
    resistant species), recovery, if any, takes place after 8 weeks
    after last treatment.

The recoding of `effect_class` maps absolute source-effect magnitudes to
three classes: source values `-1` and `1` to `0`, `-2` and `2` to `1`,
and values `-5`, `-4`, `-3`, `3`, `4`, and `5` to `2`.
