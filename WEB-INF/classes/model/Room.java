package model;

public class Room {
    private int id;
    private String roomNumber;
    private String roomType;
    private double pricePerNight;
    private int maxOccupancy;
    private String description;
    private String status; // Available, Occupied, Maintenance, etc.
    private String amenities;
    private int floorNumber;

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getRoomNumber() { return roomNumber; }
    public void setRoomNumber(String roomNumber) { this.roomNumber = roomNumber; }
    
    public String getRoomType() { return roomType; }
    public void setRoomType(String roomType) { this.roomType = roomType; }
    
    public double getPricePerNight() { return pricePerNight; }
    public void setPricePerNight(double pricePerNight) { this.pricePerNight = pricePerNight; }
    
    public int getMaxOccupancy() { return maxOccupancy; }
    public void setMaxOccupancy(int maxOccupancy) { this.maxOccupancy = maxOccupancy; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getAmenities() { return amenities; }
    public void setAmenities(String amenities) { this.amenities = amenities; }
    
    public int getFloorNumber() { return floorNumber; }
    public void setFloorNumber(int floorNumber) { this.floorNumber = floorNumber; }
    
    // Helper method to get status badge class
    public String getStatusBadgeClass() {
        switch(status.toLowerCase()) {
            case "available": return "bg-success";
            case "occupied": return "bg-danger";
            case "maintenance": return "bg-warning";
            case "reserved": return "bg-info";
            default: return "bg-secondary";
        }
    }
}
