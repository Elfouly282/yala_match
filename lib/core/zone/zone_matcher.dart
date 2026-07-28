class GeoPoint {
  const GeoPoint({required this.lat, required this.lng});

  final double lat;
  final double lng;
}

int? findZoneIdForPoint({
  required double lat,
  required double lng,
  required Map<int, List<GeoPoint>> zones,
}) {
  for (final entry in zones.entries) {
    final polygon = _normalizePolygon(entry.value);
    if (polygon.length < 3) {
      continue;
    }
    if (_isPointInsidePolygon(lat, lng, polygon)) {
      return entry.key;
    }
  }
  return null;
}

List<GeoPoint> _normalizePolygon(List<GeoPoint> polygon) {
  if (polygon.isEmpty) {
    return const [];
  }

  final normalized = <GeoPoint>[];
  for (final point in polygon) {
    if (normalized.isNotEmpty &&
        normalized.last.lat == point.lat &&
        normalized.last.lng == point.lng) {
      continue;
    }
    normalized.add(point);
  }

  if (normalized.length > 1 &&
      normalized.first.lat == normalized.last.lat &&
      normalized.first.lng == normalized.last.lng) {
    normalized.removeLast();
  }

  return normalized;
}

bool _isPointInsidePolygon(double lat, double lng, List<GeoPoint> polygon) {
  if (polygon.length < 3) return false;

  if (_isPointOnPolygonBoundary(lat, lng, polygon)) {
    return true;
  }

  var inside = false;
  var previous = polygon.length - 1;

  for (var current = 0; current < polygon.length; current++) {
    final currentLat = polygon[current].lat;
    final currentLng = polygon[current].lng;
    final previousLat = polygon[previous].lat;
    final previousLng = polygon[previous].lng;

    final intersects =
        (currentLat > lat) != (previousLat > lat) &&
        lng <
            (previousLng - currentLng) *
                    (lat - currentLat) /
                    (previousLat - currentLat) +
                currentLng;

    if (intersects) {
      inside = !inside;
    }

    previous = current;
  }

  return inside;
}

bool _isPointOnPolygonBoundary(double lat, double lng, List<GeoPoint> polygon) {
  const epsilon = 1e-9;

  for (var i = 0; i < polygon.length; i++) {
    final a = polygon[i];
    final b = polygon[(i + 1) % polygon.length];

    if ((a.lat - lat).abs() < epsilon && (a.lng - lng).abs() < epsilon) {
      return true;
    }

    final cross =
        (lng - a.lng) * (b.lat - a.lat) - (lat - a.lat) * (b.lng - a.lng);
    if (cross.abs() > epsilon) {
      continue;
    }

    final dot =
        (lat - a.lat) * (b.lat - a.lat) + (lng - a.lng) * (b.lng - a.lng);
    if (dot < -epsilon) {
      continue;
    }

    final lenSq =
        (b.lat - a.lat) * (b.lat - a.lat) + (b.lng - a.lng) * (b.lng - a.lng);
    if (lenSq < epsilon) {
      continue;
    }
    if (dot - lenSq > epsilon) {
      continue;
    }

    return true;
  }

  return false;
}
