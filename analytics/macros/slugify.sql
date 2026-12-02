{% macro slugify(text) -%}
{{ text | lower | replace(' ', '_') }}
{%- endmacro %}

{#
    {{ }} : 输出表达式的结果到SQL
    {% %} : 逻辑控制，循环，条件判断，定义Macro，定义变量
#}