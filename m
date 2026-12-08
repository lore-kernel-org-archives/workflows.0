Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723972;
	b=RCqKhqL6SNDyPj+vL0wsYdtYwFjg1PfL/UskYMuKrdGC80KEc14hI/hP+q1qPUaD5NqS
	 H4TMx08YWs2ACrLyRgEiDrXIdvH22lvtusyq1Ze3A4sRV7/TeoMi7HqXkmiS+GTNSQGLn
	 zLxm2eMnKllckGnXYPKftlNnyp51bVv2/nGfHNXZNz1gtqn03efOFxh2ybs7b7lwqeGxS
	 LOn+aUcGAmvLUgnGDTVvUUuvkIo/9R3s3Ib4QcuUU/muaQaQ7uWn5NaTfVsWoInYRtNc+
	 rx3vlhZcEChTXEEZTYQa/Ghiru3Loaygt3pEtXkmhD1ZwAywo4gq1hk+J88FNPUs3vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723972;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F1MpVEYnMPcqLkBReXzct6gGH95F/o1jioEe2MJfXD8=;
	b=dJuV6zZWQDBTf4EaGGpT0E2L7kH1tsXYFNgls9l6Q0KuBfePiumLWpYC/GfjE82bdMh1
	 EF9nbNy+21HIanpilQ4bmHsa4MkECDDuvf2s+72dWBk9USi20yfGKfDnCSeipktATnq40
	 Fypun5zSNgL+lnXgr2pgRuqfwSHHxg2m0x+uaPxOZfKk+ApTyYmMGlWpYF68dn8SQ4rVd
	 JRSpv5uyHLj4Dk94oEG59PdTEKFKesopgruPTC3lvX05xnr8pcQ81CnoyYCMtl2Wqu5kN
	 Q6TFy22E1hxgMkFbxi2gtZTt3OPrJkIn2wRaYI05Aj/sqUC+iw8FZVMsWWjgTkZu2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSyOGctB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CF8606A32D;
	Tue,  8 Dec 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSyOGctB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4587B1F00A06;
	Tue,  8 Dec 2026 09:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796723971;
	bh=F1MpVEYnMPcqLkBReXzct6gGH95F/o1jioEe2MJfXD8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cSyOGctBr+ZnI0kBidHYRTiEvGQ8Q4hx+6jOzKNDFgShfi/AoTKvl8w7OyeIAguPL
	 VUy/dtp8IEndDLmJU4Tc3bnP2C/Xl/sOKMDM06u8kL+p2HdU+A3IV6BBQv/U3dndHk
	 XluA0zGts6MeUfzjP04v0Wh+yGiYyI6UusDKHnDBPyfl48tXkaubDsS1hX4p6aJEej
	 pp+9O+7FaPHMBYb/cy27wys3+LovZCenj6gHDoz7JPoVv8qUASVw2yqqYiJt3OpkvT
	 Chm6vPiYgDwwUjziBsu8GrnP9In7IvbVPPpLbuA5rWy1+3QICm8nBlWXvy2Pi1FiMm
	 wORZ9VbxYHZug==
Date: Tue, 8 Dec 2026 09:59:25 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org, arighi@nvidia.com, 
	rostedt@goodmis.org, tj@kernel.org, konstantin@linuxfoundation.org, 
	laurent.pinchart@ideasonboard.com, kernel-team@meta.com
Subject: Re: [PATCH 0/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
Message-ID: <axfU7cvtk5nqHd0r@gremlin>
References: <cover.1796704776.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>

On Mon, Dec 07, 2026 at 08:41:40PM -0800, Chris Down wrote:
> coding-assistants.rst currently does not tell an assistant to check whether
> a fix has already been posted, and thus an assistant that follows it can
> end up writing a fix that is already on the list. That happened recently
> with a sched_ext fix, which was applied and then had to be promptly backed
> out [0].
>
> Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
> Without it, adding a step means renumbering every step after it, which
> buries the actual change in the diff. The rendered page doesn't change. If
> you don't like this for some reason, let me know and I can drop this patch.
>
> Patch 2 is the real patch to tell the assistant to check for prior art.
>
> [0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home
>
> Chris Down (2):
>   docs: coding-assistants: Let Sphinx number the bug procedure's steps
>   docs: coding-assistants: Tell assistants to search the lists for an
>     earlier fix
>
>  Documentation/process/coding-assistants.rst | 27 ++++++++++++++-------
>  1 file changed, 18 insertions(+), 9 deletions(-)
>
>
> base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
> --
> 2.56.1
>

All seems sensible to me, so for whole series:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

--
Cheers, Lorenzo
