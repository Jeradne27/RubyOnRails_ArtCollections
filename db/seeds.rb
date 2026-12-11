# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

OldenzeelGallery.create!([
    {
        artTitle: "Starry Night", 
        artist: "Vincent Van Gogh",
        dateCreated: "1889",
        locationCreated: "Saint-Paul-de-Mausole asylum in Saint-Rémy-de-Provence, France",
        lastCollection: "Museum of Modern Art, NYC",
        medium: "Oil on canvas"
    },
    {
        artTitle: "Flower Beds in Holland", 
        artist: "Vincent Van Gogh",
        dateCreated: "1883",
        locationCreated: "The Hague, Netherlands",
        lastCollection: "National Gallery of Arts, Washington, D.C.",
        medium: "Oil on canvas"
    },
    {
        artTitle: "The Old Tower at Dusk", 
        artist: "Vincent Van Gogh",
        dateCreated: "1884",
        locationCreated: "Nuenen, Netherlands",
        lastCollection: "Private collection",
        medium: "Oil on canvas"
    },
    {
        artTitle: "The City Rises", 
        artist: "Umberto Boccioni",
        dateCreated: "1910",
        locationCreated: "Milan, Italy",
        lastCollection: "Museum of Modern Art, NYC",
        medium: "Oil on canvas"
    },
    {
        artTitle: "Picture with a Black Arch", 
        artist: "Wassily Kandinsky",
        dateCreated: "1912",
        locationCreated: "Munich, Germany",
        lastCollection: "Centre Pompidou, Paris",
        medium: "Oil on canvas"
    }
])

LeLouvreGallery.create!([
    {
        artTitle: "Mona Lisa", 
        artist: "Leonardo da Vinci",
        dateCreated: "1503",
        locationCreated: "Florence, Italy",
        lastCollection: "Le Louvre",
        medium: "Oil on wood"
    },
    {
        artTitle: "Liberty Leading the People", 
        artist: "Eugène Delacroix",
        dateCreated: "1830",
        locationCreated: "Paris, France",
        lastCollection: "Le Louvre",
        medium: "Oil on canvas"
    },
    {
        artTitle: "The Coronation of Napoleon", 
        artist: "Jocques-Louis David",
        dateCreated: "1807",
        locationCreated: "Paris, France",
        lastCollection: "Le Louvre",
        medium: "Oil on canvas"
    },
    {
        artTitle: "The Raft of the Medusa", 
        artist: "Théodore Géricault",
        dateCreated: "1818",
        locationCreated: "Paris, France",
        lastCollection: "Le Louvre",
        medium: "Oil on canvas"
    },
    {
        artTitle: "The Lace Maker", 
        artist: "Johannes Vermeer",
        dateCreated: "1669",
        locationCreated: "Delft, Netherlands",
        lastCollection: "Le Louvre",
        medium: "Oil on canvas"
    }
])

MetGallery.create!([
    {
        artTitle: "Washington Crossing the Delaware", 
        artist: "Emanuel Leutze",
        dateCreated: "1851",
        locationCreated: "Kunstakademie Düsseldork, Germany",
        lastCollection: "The MET",
        medium: "Oil on canvas"
    },
    {
        artTitle: "Water Lilies", 
        artist: "Claude Monet",
        dateCreated: "1890",
        locationCreated: "Giverny, France",
        lastCollection: "The MET",
        medium: "Oil on canvas"
    },
    {
        artTitle: "Madame X", 
        artist: "John Singer Sargent",
        dateCreated: "1883",
        locationCreated: "Paris, France",
        lastCollection: "The MET",
        medium: "Oil on canvas"
    },
    {
        artTitle: "Autumn Rhythms: Number 30", 
        artist: "Jackson Pollock",
        dateCreated: "1950",
        locationCreated: "East Hampton, New York",
        lastCollection: "The MET",
        medium: "Enamel on canvas"
    },
    {
        artTitle: "Before and After I", 
        artist: "Andy Warhol",
        dateCreated: "1961",
        locationCreated: "NYC, New York",
        lastCollection: "The MET",
        medium: "Casein on canvas"
    }
])