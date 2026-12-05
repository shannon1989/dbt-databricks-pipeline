{% test non_negative(model, column_name) %}

with validation as (

    select
        {{ column_name }} as non_negative_field

    from {{ model }}

),

validation_errors as (

    select
        non_negative_field

    from validation
    -- if this is true, then non_negative_field is actually negative!
    where non_negative_field < 0

)

select *
from validation_errors

{% endtest %}