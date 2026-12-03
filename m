Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283079;
	b=wz2Vv0WW/tvg5cVgkMYTNwv2cUmgDPcROCQwcCWkQg+0JmwpHE9FPdKrMQCmU/KlYvg2
	 IY1Gfr/UpGUIOp8hMMC4ZXEu7ThiG/EytVsd/ersOA7aeNt6E7aF1ewG1asbNw9DwkYZy
	 wh91SRLZo74/thd48kQuoKhyU+z38iZHP11klQ2OndsX3GnvyWZ22TTaBygOqjgRrH4cq
	 sGlapoYRB9hjmsGIYhJhWUJqOdMw7ta3QTeEqhl9kSMfOQ7y4E+KpNwf35aDLJbvLeSY2
	 NxLBXNkkGVXQ3+e3jMXaw7jdpb2JfsHth86MbaCRlLwnwcKt8G/9oFyMRVr53o2NPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283079;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jDVXK3yBMmcmP9IdWBoUUI0mYGEauXERvEpNTODmj9Y=;
	b=Ey/6YvN89m0IrNE2KYgLZz/kRl4hvn2qq5X1Hfj36SYyBgJJkSJNSD2hG5SxIpHIiELR
	 ytUa6C1e4ZsibEVB1uUXLhqjJ/UmGBtRWE3UCibcpnrGaT/ALzEz8fLfzkIVeGowWter9
	 cCLOileemX6izQza09oYfZp/6STgO5AVbsT0TrGbjWIKtXyMgaWFKMvVhsui0gYn5CSzO
	 EN6gc5G5IUkTsXsRnBWZtJwmDwtEZXbMItkqKk4hRgIrddfkHqk44U3gDkkJx6k//hAh6
	 m2AmHsMDEa2E2w2EQpYyTnul7j2nNvuvTCnURTjQT0klQSqabenrv6aBGLC3hfzNeYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSo7gihk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D7F606A32F;
	Thu,  3 Dec 2026 07:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSo7gihk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C2B1F000C1;
	Thu,  3 Dec 2026 07:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796283078;
	bh=jDVXK3yBMmcmP9IdWBoUUI0mYGEauXERvEpNTODmj9Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSo7gihk/HXmgpt4+wG+Q7NPsWEaJ/v7tay85x4zDNCallqpndkC3apXrSBSeRGlZ
	 m2nQRc4QPf1YIBvNCTaJPy/QS7IciKeN+ls6n+64GOovVyrenw9j/1hi6G3THOfWc0
	 /w9HlXKvrUwv3UlCRTJK2+/vNkoyh1KTHcw2RwFA=
Date: Thu, 3 Dec 2026 08:31:07 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Srinivas Eeda <srinivas.eeda@oracle.com>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Carlos Bilbao <carlos.bilbao@kernel.org>,
	Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
	Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
	Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH] docs: process: Update Oracle's hardware embargo
 ambassador
Message-ID: <2026120327-prudishly-marbled-5ff8@gregkh>
References: <20261203072001.97054-1-srinivas.eeda@oracle.com>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203072001.97054-1-srinivas.eeda@oracle.com>

On Thu, Dec 03, 2026 at 07:19:21AM +0000, Srinivas Eeda wrote:
> Unfortunately Konrad Rzeszutek Wilk has left Oracle. Nominating
> Todd Vierling as it's ambassador for the embargoed hardware issues
> process.
> 
> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>

For some reason you didn't cc: Todd on this, trying to sneak them in
here without them noticing?  Please fix that up, AND get their
signed-off-by on the change for obvious reasons.

thanks,

greg k-h
