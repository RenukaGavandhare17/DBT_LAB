{% set value = 10 %}

SELECT
    {% if value > 5 %}
        'High' AS result
    {% else %}
        'Low' AS result
    {% endif %}
