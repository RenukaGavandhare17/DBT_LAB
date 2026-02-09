-- Example of variables
{% set username = "Jack" %}

-- Example of a list
{% set columns = ['id', 'name', 'price'] %}

SELECT
    '{{ username }}' AS user_name,

    -- Loop
    {% for col in columns %}
        '{{ col }}' AS {{ col }}{% if not loop.last %},{% endif %}
    {% endfor %}
