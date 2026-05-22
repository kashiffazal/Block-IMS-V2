import React, { useState } from 'react';

const RepairForm = () => {
  const [location, setLocation] = useState(null);
  const [locationDenied, setLocationDenied] = useState(false);

  const handleSubmit = async (e) => {
    e.preventDefault();
    try {
      // Attempt to get user's location
      const position = await new Promise((resolve, reject) => {
        navigator.geolocation.getCurrentPosition(resolve, reject);
      });
      console.log(position.coords);
      // Extract latitude and longitude from position object
      const { latitude, longitude } = position.coords;

      // Set location state with user's coordinates
      setLocation({ latitude, longitude });

      setLocationDenied(false);
      // Submit form data along with location to server
      const formData = new FormData(e.target);
      formData.append('latitude', latitude);
      formData.append('longitude', longitude);
      alert('Submit');
      // const response = await fetch('/submit-form', {
      //   method: 'POST',
      //   body: formData,
      // });
      // Handle response from server
    } catch (error) {
      console.error('Error getting location:', error);
      // Check if error is due to permission denied
      if (error.code === error.PERMISSION_DENIED) {
        setLocationDenied(true); // Set locationDenied state to true
      }
      // Handle other errors
    }
  };

  return (
    <form onSubmit={handleSubmit}>
      <label htmlFor="truckModel">Truck Model:</label>
      <input type="text" id="truckModel" name="truckModel" required />

      {/* Other form fields... */}

      {locationDenied && (
        <p>
          Location access is required to proceed with the service. Please enable
          location access in your browser settings or manually input your location.
        </p>
      )}

      <button type="submit">Submit</button>
    </form>
  );
};

export default RepairForm;
