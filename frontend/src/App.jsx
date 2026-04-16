import React, { useState } from 'react';
import axios from 'axios';
import { Briefcase, FileText, CheckCircle } from 'lucide-react';

function App() {
  const [file, setFile] = useState(null);
  const [matches, setMatches] = useState([]);
  const [loading, setLoading] = useState(false);

  const handleUpload = async () => {
    if (!file) { alert("Please select a file first!"); return; }
    setLoading(true);
    const formData = new FormData();
    formData.append('file', file);

    try {
      const response = await axios.post('http://127.0.0.1:8000/match', formData);
      setMatches(response.data.matches);
    } catch (error) {
      alert("Error: Is your Backend (port 8000) running?");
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

        <div className="bg-white rounded-2xl shadow-sm border border-slate-200 p-8 mb-8 text-center">
          <input type="file" className="mb-4 text-sm" onChange={(e) => setFile(e.target.files[0])} />
          <button onClick={handleUpload} disabled={loading} className="w-full bg-blue-600 text-white px-8 py-3 rounded-xl font-bold hover:bg-blue-700 transition-all">
            {loading ? "Analyzing Skills..." : "Find My Match"}
          </button>
        </div>

        <div className="space-y-4">
          {matches.map((job, index) => (
            <div key={index} className="bg-white p-6 rounded-2xl border border-slate-100 flex items-center justify-between">
              <div className="flex gap-4 items-center">
                <Briefcase className="text-blue-600" size={24} />
                <div>
                  <h3 className="font-bold text-slate-800">{job.title}</h3>
                  <p className="text-sm text-slate-500">{job.company}</p>
                </div>
              </div>
              <div className="text-right">
                <div className="text-2xl font-black text-blue-600">{job.score}%</div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </div>
  );
}

export default App;
