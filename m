Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421749;
	b=PeJ2nxergiuQwgC6+hgXyeMylrjGzwrtsXvY+2DJn9vqGURHSz5s0fTq65CnPgaM2YRp
	 tqyLM5kDy1vsLPaFoxdV9tSqUcoV51NIlb2kXipHBo9MJMJAP5RjoNnVF8pMmmSiFNoYP
	 2hL93KRsCWLBWpMjXt/jbrbJO+IdLjEGF05zqVhy09lZmYiD7O+u6gJuNvFee9k7kkqYc
	 7hLfn8e4zNsKgjqhMve2LUPUu5Wc07kuHeXr2PbdyV8eUGmhfbvaOrMU2MpvauNpBcI9o
	 EX4LPRljbSFoAEoz4V4N5J3KGI/muZTYLNErHAXY6Yf1BZzy2HxsilIyVQ17xg3ZpIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=l1WdjiaPMuLwAMsxS8fEeeOOtopGLmMuZA3TsBpxSM8=;
	b=1d2f7MmYMWdDMe4bPtsX5MwLeOAc9iEEqiMzkbBZaPUvcMSwioOJoXzlW2KKjwsgj0RJ
	 bnXjsJ02br+USfSherxROvivsnUafcpTSufmebpkkn3rXTSa2znb0y/lkvN5kfKDvS+J2
	 gSoMEgzxeMAyZPFYYua+hw6TyViWq4HXdfoL4nfHCn0lSHQupY9UKYZKIRx/lXx/Kp+AC
	 KYiKoLmMjHlb5zRQMtMfzAZFzoFQT9N8rqozPZVjikQzWc0rIEek/o6pH9dvdiuVaCUyi
	 mT9wBfO5eOasHapTo1Zl/GFWLbPTB/nOnhmvLXqpAcJvvzMvO9tI/cSyWjJBrdUNgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d61ycj+p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEBF606A330;
	Fri,  4 Dec 2026 22:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d61ycj+p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96BF71F00936;
	Fri,  4 Dec 2026 22:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796421749;
	bh=l1WdjiaPMuLwAMsxS8fEeeOOtopGLmMuZA3TsBpxSM8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d61ycj+pYHAZUTIOvTZY5QCS6zUjRNjjXg5oC2tn5JN6Pd7edgke3kkemWl2rivbB
	 xXJMI24dSb+0i29W6YNNllh79TsXsa/K+yNfWYV5dYp7Y387KPY3C89sImJ2TWrolS
	 2GPvPG7kdOPM8afPVe6im6bIpknFz45S5S3rPrLk=
Date: Sat, 5 Dec 2026 07:02:27 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Nick Desaulniers <ndesaulniers@google.com>
Cc: Srinivas Eeda <srinivas.eeda@oracle.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, todd.vierling@oracle.com
Subject: Re: [PATCH] docs: process: Update Oracle's hardware embargo
 ambassador
Message-ID: <2026120548-tinwork-pager-1fcb@gregkh>
References: <20261203072001.97054-1-srinivas.eeda@oracle.com>
 <2026120327-prudishly-marbled-5ff8@gregkh>
 <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
 <CAKwvOdnCWQaHGRPFmgCJv2rM_uRydxmYhzHMsTrgJWh_8pdxBg@mail.gmail.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKwvOdnCWQaHGRPFmgCJv2rM_uRydxmYhzHMsTrgJWh_8pdxBg@mail.gmail.com>

On Fri, Dec 04, 2026 at 01:21:44PM -0800, Nick Desaulniers wrote:
> On Fri, Dec 4, 2026 at 12:53 PM Srinivas Eeda <srinivas.eeda@oracle.com> wrote:
> >
> > Hi Greg,
> >
> > ...
> > >> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> > >
> > > For some reason you didn't cc: Todd on this, trying to sneak them in
> > > here without them noticing?  Please fix that up, AND get their
> > > signed-off-by on the change for obvious reasons.
> >
> > My apologies for missing to cc Todd, will send a v2 with his signed-off-by
> 
> Is Todd incapable of sending?  Why are you doing this on their behalf?
> 
> (I'm happy to catch folks up to speed on using `b4` to send patches:
> https://b4.docs.kernel.org/en/latest/contributor/overview.html#what-is-the-b4-contributor-workflow)

Note, anyone who is listed on this list had better be able to send
email, and be a part of the kernel community in general, otherwise it's
kind of pointless.

thanks,

greg k-h
