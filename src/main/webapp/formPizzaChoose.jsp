<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>

<html lang="ru">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">


    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <title>HomeWork</title>
</head>

<body class="bg-light">

    <div class="container min-vh-100 d-flex align-items-center">
        <div class="row w-100 justify-content-center">
            <div class="col-md-6 mb-3">
                <div class="card shadow p-4">
                    <h4 class="mb-3">Заказать пиццу</h4>
                    <form action="pizzaChoose" method="post">
                        <div class="mb-3">
                            <label class="form-label">Выберите пиццу: </label>

                            <c:forEach var="m" items="${listPizzaMenu}">
                                <div class="mb-3 form-check">
                                    <input class="form-check-input" type="radio" id="pizza_${m.name()}" name="pizza"
                                        value="${m.name()}">
                                    <label class="form-check-label" for="pizza_${m.name()}">
                                        <c:out value="${m.description}" />
                                    </label>
                                </div>
                            </c:forEach>
                        </div>


                        <div class="mb-3">
                            <label class="form-label d-block">Топпинги (опционально):</label>


                            <div id="toppingsContainer"></div>

                            <button type="button" id="addToppingBtn" class="btn btn-outline-secondary btn-sm mt-2">
                                + Добавить топпинг
                            </button>
                        </div>

                        <template id="toppingRowTpl">
                            <div class="d-flex gap-2 align-items-start mb-2">
                                <select class="form-select" name="toppings">
                                    <option value="" selected disabled>— выберите топпинг —</option>
                                    <c:forEach var="t" items="${toppingsList}">
                                        <option value="${t.name()}">${t.description}</option>
                                    </c:forEach>
                                </select>
                                <button type="button"
                                    class="btn btn-outline-danger btn-sm remove-topping">Удалить</button>
                            </div>
                        </template>

                        <div class="mb-3">
                            <label for="password" class="form-label">Укажите имя</label>
                            <input type="text" id="name" name="name" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Укажите контактный телефон</label>
                            <input type="tel" id="phone" name="phone" pattern="\+7\s?\(?\d{3}\)?\s?\d{3}-?\d{2}-?\d{2}"
                                placeholder="+7 (___) ___-__-__" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Укажите email</label>
                            <input type="email" id="email" name="email" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label for="password" class="form-label">Укажите адрес доставки</label>
                            <input type="text" id="address" name="address" class="form-control" required>
                        </div>

                        <div id="map" style="height:420px" class="mb-3"></div>
                        <button type="submit" class="btn btn-primary w-100">Сделать заказ</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://api-maps.yandex.ru/2.1/?apikey=YOUR_API_KEY&lang=ru_RU"></script>
    <script>
      ymaps.ready(function () {
        const map = new ymaps.Map('map', {
          center: [55.790, 49.120],
          zoom: 12,
          controls: ['zoomControl','typeSelector','fullscreenControl']
        });

        const zoneCoords = [
          [55.806,49.060],
          [55.825,49.115],
          [55.810,49.180],
          [55.770,49.185],
          [55.760,49.110]
        ];

        const zone = new ymaps.Polygon([zoneCoords], {hintContent: 'Зона доставки'}, {
          fillColor: '#2ecc7044',
          strokeColor: '#27ae60',
          strokeWidth: 2
        });

        map.geoObjects.add(zone);

        map.events.add('click', function (e) {
          const p = e.get('coords');
          const inside = zone.geometry.contains(p);
          map.balloon.open(p, inside ? 'В зоне доставки' : 'Вне зоны доставки');
        });
      });
    </script>
    <script>
        (function () {
            const container = document.getElementById('toppingsContainer');
            const tpl = document.getElementById('toppingRowTpl');
            const addBtn = document.getElementById('addToppingBtn');

            function addToppingRow() {
                const node = tpl.content.firstElementChild.cloneNode(true);
                container.appendChild(node);
            }

            addBtn.addEventListener('click', addToppingRow);

            container.addEventListener('click', function (e) {
                if (e.target.classList.contains('remove-topping')) {
                    e.target.closest('.d-flex').remove();
                }
            });
        })();
    </script>

</body>