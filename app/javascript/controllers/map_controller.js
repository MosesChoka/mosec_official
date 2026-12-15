import { Controller } from "@hotwired/stimulus"
import L from "leaflet"

export default class extends Controller {
  static values = {
    lat: { type: Number, default: -1.2921 },
    lng: { type: Number, default: 36.8219 },
    zoom: { type: Number, default: 12 },
    markers: { type: Array, default: [] }
  }

  connect() {

	  this.map = L.map(this.element).setView([this.latValue, this.lngValue], this.zoomValue)
	  const streets = L.tileLayer("https://tile.openstreetmap.org/{z}/{x}/{y}.png", {maxZoom: 19,attribution: "&copy; OpenStreetMap contributors"})
	  const satellite = L.tileLayer("https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}",{
		  maxZoom: 19,
		  attribution: "Tiles &copy; Esri &mdash; Source: Esri, Maxar, Earthstar Geographics, and the GIS User Community"
	  }
	  )
	  streets.addTo(this.map)
	  L.control.layers({ "Streets": streets, "Satellite": satellite }).addTo(this.map)
	  const points = []
	  this.markersValue.forEach(({ name, lat, lng }) => {
		  const popup = document.createElement("span")
		  popup.textContent = name
		  L.marker([lat, lng]).addTo(this.map).bindPopup(popup)
		  points.push([lat, lng])
	  })
	  if (points.length > 1) this.map.fitBounds(points, { padding: [30, 30]}
	  )

	  // Custom blue marker with a green ring
  	const icon = L.divIcon({
    		className: '',
    		html: '<div class="w-6 h-6 rounded-full bg-[#2b7fff] border-4 border-white ring-4 ring-emerald-500/50 shadow-lg"></div>',
    		iconSize: [24, 24],
    		iconAnchor: [12, 12]
  		});

  	  L.marker(pos, { icon }).addTo(map);


	    // Enable scroll zoom only after the map is clicked
	  map.on('click', () => map.scrollWheelZoom.enable());
  	  map.on('mouseout', () => map.scrollWheelZoom.disable());

  }

  disconnect() {
    // prevents "Map container is already initialized" with Turbo navigation
    if (this.map) {
      this.map.remove()
      this.map = null
    }
  }
}
