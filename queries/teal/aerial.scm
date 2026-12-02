; name is an identifier, or function_name/table_function_name (renamed upstream)
(function_statement
  name: (_) @name
  (#set! "kind" "Function")) @symbol

(var_declaration
  (var_declarators
    (var
      name: (identifier) @name))
  (expressions
    (anon_function) @symbol)
  (#set! "kind" "Function")) @start

(var_assignment
  (assignment_variables
    (var
      (index
        (identifier)
        (identifier) @name)))
  (expressions
    (anon_function) @symbol)
  (#set! "kind" "Function")) @start
