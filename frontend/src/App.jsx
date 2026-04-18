import React, { useState } from 'react';
import axios from 'axios';
import { Briefcase, FileText, CheckCircle } from 'lucide-react';

function App() {
  const [file, setFile] = useState(null);
  const [matches, setMatches] = useState([]);
  const [loading, setLoading] = useState(false);

  const handleUpload = async () => {
    if (!file) {
      alert("Please select a file first!");
      return;
    }
    
    setLoading(true);
    const formData = new FormData();
    formData.append('file', file);

    try {
      // Step 2: Fix the URL to match the CORS policy (localhost)
      const response = await axios.post('http://localhost:8000/match', formData);
      
      // Update state with the results array
      setMatches(response.data.matches);
    } catch (error) {
      console.error("Connection Error:", error);
      alert("Backend error: Check if the FastAPI server is running on port 8000.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-slate-50 p-6 md:p-12">
      <div className="max-w-3xl mx-auto">
        <header className="mb-10 text-center">
          <h1 className="text-3xl font-extrabold text-blue-600">VCC Job Matcher</h1>
          <p className="text-slate-500 mt-2">Personalized career matching for CST Students</p>
        </header>

        {/* Upload Section */}
        <div className="bg-white rounded-2xl shadow-sm border border-slate-200 p-8 mb-8">
          <input 
            type="file" 
            className="mb-4 text-sm block w-full text-slate-500 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-sm file:font-semibold file:bg-blue-50 file:text-blue-700 hover:file:bg-blue-100"
            onChange={(e) => setFile(e.target.files[0])}
          />
          <button 
            onClick={handleUpload} 
            disabled={loading}
            className="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 px-4 rounded-xl transition-all disabled:bg-slate-300"
          >
            {loading ? "Analyzing Skills..." : "Find My Match"}
          </button>
        </div>

        {/* Results Section */}
        <div className="space-y-4">
          {matches.map((job, index) => (
            <div key={index} className="bg-white p-6 rounded-2xl border border-slate-200 flex justify-between items-center shadow-sm hover:shadow-md transition-shadow">
              <div className="flex gap-4 items-center">
                <Briefcase className="text-blue-600" size={24} />
                <div>
                  <h3 className="font-bold text-slate-800">{job.title}</h3>
                  <p className="text-sm text-slate-500">{job.company}</p>
                  
                  {/* Skill Tags */}
                  <div className="flex flex-wrap gap-2 mt-2">
                    {job.matched_skills.map((skill, sIndex) => (
                      <span 
                        key={sIndex} 
                        className="bg-green-100 text-green-700 text-[10px] font-bold px-2 py-1 rounded-md uppercase tracking-wider border border-green-200"
                      >
                        {skill}
                      </span>
                    ))}
                  </div>
                </div>
              </div>
              <div className="text-right">
                <div className="text-2xl font-black text-blue-600">{job.score}%</div>
              </div>
            </div>
          ))}
          
          {matches.length === 0 && !loading && (
            <p className="text-center text-slate-400 mt-10">Upload your CV to see your top career matches.</p>
          )}
        </div>
      </div>
    </div>
  );
}

export default App;
