
classdef secante
  properties (Access = protected)
    _x0_inicial;
    _x1_inicial;
    x_raiz;
  endproperties

  methods
    function obj = metodo_de_secante()
      obj._x0_inicial = 0.0;
      obj._x1_inicial = 0.0;
      obj.x_raiz = 0.0;
    end
    function obj = set_x0_inicial(obj, x0)
      obj._x0_inicial = x0;
    end

    function obj = set_x1_inicial(obj, x1)
      obj._x1_inicial = x1;
    end

    function obj = set_x_raiz(obj, xr)
      obj.x_raiz = xr;
    end

    function aprox = aproximacion(obj, funcion)
      f = funcion;
      x0 = obj._x0_inicial;
      x1 = obj._x1_inicial;
      if (f(x1) - f(x0) == 0)
        error('Division por cero');
      end
      aprox = x1 - f(x1) * ((x1 - x0) / (f(x1) - f(x0)));
    end

    function val = get_x_raiz(obj)
      val = obj.x_raiz;
    end

    function [obj, n_valor] = nuevo_valor(obj, funcion)
      f = funcion;
      if (f(obj._x0_inicial) == f(obj._x1_inicial))
        n_valor = false;
        return;
      endif
      nueva_raiz = obj.aproximacion(f);
      obj._x0_inicial = obj._x1_inicial;
      obj._x1_inicial = nueva_raiz;
      obj.x_raiz = nueva_raiz;
      n_valor = true;
    end
  end
end
